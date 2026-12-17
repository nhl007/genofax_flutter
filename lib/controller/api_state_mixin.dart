import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:genofax_flutter/utils/error_reporter.dart';
import 'package:get/get.dart';

/// Shared failure, loading and build-phase handling for controllers that call
/// the API.
///
/// Fetches used to run bare, so a single thrown exception left the loading flag
/// true forever and the reason never reached the user or Crashlytics.
mixin ApiStateMixin on GetxController {
  final RxString lastError = ''.obs;

  bool get hasError => lastError.value.isNotEmpty;

  void clearError() => lastError.value = '';

  /// Runs [action] and converts any failure into [lastError] instead of an
  /// unhandled async error.
  ///
  /// [loading] is held true for the duration of the call, including on failure.
  /// [onNotFound] turns a 404 into an empty state instead of an error, which is
  /// how this backend reports "no kit yet" and "no report found".
  Future<void> guard(
    Future<void> Function() action, {
    String? reason,
    RxBool? loading,
    void Function()? onNotFound,
  }) async {
    await _afterBuildPhase();
    loading?.value = true;
    lastError.value = '';
    try {
      await action();
    } on ApiException catch (error, stackTrace) {
      if (error.isNotFound && onNotFound != null) {
        onNotFound();
        return;
      }
      lastError.value = error.message;
      if (error.statusCode == null || error.statusCode! >= 500) {
        await reportError(error, stackTrace, reason: reason ?? '$runtimeType');
      }
    } catch (error, stackTrace) {
      lastError.value = 'Something went wrong. Please try again.';
      await reportError(error, stackTrace, reason: reason ?? '$runtimeType');
    } finally {
      loading?.value = false;
    }
  }

  /// Completes once the framework is no longer mid-build.
  ///
  /// Every screen starts its fetch from `initState`, and one starts it from
  /// `build`, so everything before this method's first await runs inside the
  /// build phase. Writing to an observable there marks a listening `Obx` dirty
  /// while the framework is still building it, which Flutter rejects.
  Future<void> _afterBuildPhase() {
    final SchedulerBinding binding = SchedulerBinding.instance;
    final SchedulerPhase phase = binding.schedulerPhase;
    if (phase == SchedulerPhase.idle ||
        phase == SchedulerPhase.postFrameCallbacks) {
      return Future<void>.value();
    }
    final Completer<void> completer = Completer<void>();
    binding.addPostFrameCallback((_) => completer.complete());
    return completer.future;
  }
}
