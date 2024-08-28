import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../theme/style.dart';

class ProductPurchasePage extends StatefulWidget {
  final String purchaseUrl;

  const ProductPurchasePage({Key? key, required this.purchaseUrl}) : super(key: key);

  @override
  State<ProductPurchasePage> createState() => _ProductPurchasePageState();
}

class _ProductPurchasePageState extends State<ProductPurchasePage> {
  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) WebView.platform = AndroidWebView();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Purchase",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorTertiary,
          ),
        ),
      ),
      body: WebView(
        javascriptMode: JavascriptMode.unrestricted,
        initialUrl: widget.purchaseUrl,
      ),
    );
  }
}
