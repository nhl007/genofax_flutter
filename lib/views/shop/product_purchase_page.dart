import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../theme/dimens.dart';

class ProductPurchasePage extends StatefulWidget {
  final String purchaseUrl;

  const ProductPurchasePage({Key? key, required this.purchaseUrl})
      : super(key: key);

  @override
  State<ProductPurchasePage> createState() => _ProductPurchasePageState();
}

class _ProductPurchasePageState extends State<ProductPurchasePage> {
  late final WebViewController _controller;
  int _loadProgress = 0;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (mounted) setState(() => _loadProgress = progress);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.purchaseUrl));
  }

  Future<void> _handleBack(bool didPop) async {
    if (didPop) return;
    if (await _controller.canGoBack()) {
      await _controller.goBack();
    } else if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isLoading = _loadProgress < 100;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) =>
          _handleBack(didPop),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Purchase",
            style: theme.textTheme.displayMedium,
          ),
          leading: IconButton(
            onPressed: () => _handleBack(false),
            splashRadius: 20,
            icon: Icon(
              size: Dimens.backArrowSize,
              Icons.arrow_back_ios,
              color: theme.colorScheme.colorPrimary,
            ),
          ),
          bottom: isLoading
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(2),
                  child: LinearProgressIndicator(
                    value: _loadProgress / 100,
                    minHeight: 2,
                    backgroundColor: Colors.transparent,
                  ),
                )
              : null,
        ),
        body: SafeArea(
          child: WebViewWidget(controller: _controller),
        ),
      ),
    );
  }
}
