import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

/// The bordered chrome shared by [InputField] and [InputFieldWithIcon].
///
/// Tracks descendant focus itself so neither caller has to own a `FocusNode`
/// just to draw a focus ring.
class InputFieldShell extends StatefulWidget {
  final String? title;
  final bool isEnabled;
  final Color? borderColor;
  final Widget child;

  const InputFieldShell({
    super.key,
    required this.child,
    this.title,
    this.borderColor,
    this.isEnabled = true,
  });

  @override
  State<InputFieldShell> createState() => _InputFieldShellState();
}

class _InputFieldShellState extends State<InputFieldShell> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color restingBorder =
        widget.borderColor ?? theme.colorScheme.colorTertiary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Text(widget.title!, style: theme.textTheme.titleSmall),
          ),
        Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: (bool hasFocus) {
            if (hasFocus != _isFocused) setState(() => _isFocused = hasFocus);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            margin: widget.title != null
                ? const EdgeInsets.only(top: Dimens.marginExtraSmall)
                : EdgeInsets.zero,
            padding: const EdgeInsets.only(left: 12),
            constraints: const BoxConstraints(minHeight: Dimens.minTapTarget),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimens.cornerRadiusRegular),
              border: Border.all(
                color: _isFocused
                    ? theme.colorScheme.colorTextFocus
                    : restingBorder,
                width: _isFocused ? 1.5 : 0.5,
              ),
              color: widget.isEnabled
                  ? theme.colorScheme.colorTextInverse
                  : theme.colorScheme.colorBackgroundDisabled,
            ),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}
