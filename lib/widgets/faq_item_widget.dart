import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/faq_item.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:get/get.dart';
import 'package:html/dom.dart' as dom;
import 'package:url_launcher/url_launcher.dart';

class FaqItemWidget extends StatefulWidget {
  FaqItem faqItem;
  bool isExpanded = false;

  FaqItemWidget({Key? key, required this.faqItem, required this.isExpanded})
      : super(key: key);

  @override
  State<FaqItemWidget> createState() => _FaqItemWidgetState();
}

class _FaqItemWidgetState extends State<FaqItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MyTheme.marginSmall,
        vertical: 2,
      ),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MyTheme.cornerRadiusLarge),
        ),
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MyTheme.marginSmall,
            vertical: MyTheme.marginMedium,
          ),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    widget.isExpanded = !widget.isExpanded;
                  });
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/icons/ic_faq.png",
                      height: 26,
                      width: 26,
                    ),
                    SizedBox(
                      width: MyTheme.marginExtraSmall,
                    ),
                    Expanded(
                      child: Html(
                        data: widget.faqItem.title,
                        style: {
                          "body": htmlTextStyle.copyWith(
                            color: MyTheme.colorTextDark,
                            fontSize: FontSize(MyTheme.textSizeLarge),
                            lineHeight: const LineHeight(1.3),
                          ),
                        },
                      ),
                    ),
                    SizedBox(
                      width: MyTheme.marginExtraSmall,
                    ),
                    Image.asset(
                      widget.isExpanded
                          ? "assets/icons/ic_faq_collapse.png"
                          : "assets/icons/ic_faq_expand.png",
                      height: 24,
                      width: 24,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: widget.isExpanded ? null : 0.0,
                child: AnimatedOpacity(
                  opacity: widget.isExpanded ? 1 : 0,
                  duration: const Duration(milliseconds: 500),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 31,
                      right: 31,
                      top: 8,
                    ),
                    child: Html(
                      data: widget.faqItem.details,
                      style: {
                        "body": htmlTextStyle,
                      },
                      onLinkTap: (String? url,
                          RenderContext context,
                          Map<String, String> attributes,
                          dom.Element? element) {
                        if(url != null){
                          _launchUrl(Uri.parse(url));
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchUrl(_url) async {
    if (!await launchUrl(_url)) {
      throw 'Could not launch $_url';
    }
  }
}
