import 'dart:io';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../my_theme.dart';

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
    // Enable virtual display.
    if (Platform.isAndroid) WebView.platform = AndroidWebView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: MyTheme.colorPrimary,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            Icons.arrow_back,
            color: MyTheme.white,
          ),
        ),
        title: Text(
          "Purchase",
          style: textStyleTitle.copyWith(color: MyTheme.white),
        ),
      ),
      body: WebView(
        javascriptMode: JavascriptMode.unrestricted,
        initialUrl: widget.purchaseUrl,
      ),
    );
  }
}
