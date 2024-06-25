import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/faq_item.dart';
import 'package:genofax_flutter/my_theme.dart';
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
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusLarge,
        ),
      ),
      margin: EdgeInsets.only(
        top: MyTheme.marginRegular,
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                widget.isExpanded = !widget.isExpanded;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginMedium,
                vertical: MyTheme.marginSmall,
              ),
              decoration: BoxDecoration(
                color: widget.isExpanded
                    ? MyTheme.colorHighlightBackground
                    : MyTheme.colorCardBackground,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Html(
                      data: widget.faqItem.title,
                      style: {
                        "body": htmlTextStyle.copyWith(
                          color: MyTheme.colorTextDark,
                          fontSize: FontSize(
                            MyTheme.textSizeSmall,
                          ),
                          lineHeight: const LineHeight(1.3),
                          fontWeight: FontWeight.w400,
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
                    height: 20,
                    width: 20,
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginMedium,
              vertical: MyTheme.marginSmall,
            ),
            decoration: BoxDecoration(
              color: MyTheme.colorTagBackground,
            ),
            height: widget.isExpanded ? null : 0.0,
            child: AnimatedOpacity(
              opacity: widget.isExpanded ? 1 : 0,
              duration: const Duration(milliseconds: 500),
              child: Html(
                data: widget.faqItem.details,
                style: {
                  "body": htmlTextStyle.copyWith(
                    fontSize: FontSize(
                      MyTheme.textSizeSmall,
                    ),
                  ),
                },
                onLinkTap: (url, _, __) {
                  if (url != null) {
                    _launchUrl(Uri.parse(url));
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }
}
