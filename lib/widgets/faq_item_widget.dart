import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/faq_item.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class FaqItemWidget extends StatefulWidget {
  FaqItem faqItem;
  bool isExpanded = false;

  FaqItemWidget({Key? key, required this.faqItem, required this.isExpanded}) : super(key: key);

  @override
  State<FaqItemWidget> createState() => _FaqItemWidgetState();
}

class _FaqItemWidgetState extends State<FaqItemWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusRegular,
        ),
      ),
      margin: EdgeInsets.only(
        top: ThemeColors.marginRegular,
      ),
      elevation: ThemeColors.cardElevationRegular,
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
                horizontal: ThemeColors.marginMedium,
                vertical: ThemeColors.marginSmall,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                  topRight: Radius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                  bottomLeft: Radius.circular(
                    widget.isExpanded ? 0 : ThemeColors.cornerRadiusRegular,
                  ),
                  bottomRight: Radius.circular(
                    widget.isExpanded ? 0 : ThemeColors.cornerRadiusRegular,
                  ),
                ),
                color: widget.isExpanded ? theme.colorScheme.colorBackgroundSecondary : theme.colorScheme.colorBackgroundHelp,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Html(
                      data: widget.faqItem.title,
                      style: {
                        "body": CommonTextStyle.htmlBodyMedium.copyWith(
                          color: theme.colorScheme.colorTextTitle,
                        ),
                      },
                    ),
                  ),
                  SizedBox(
                    width: ThemeColors.marginExtraSmall,
                  ),
                  Image.asset(
                    widget.isExpanded ? "assets/icons/ic_faq_collapse.png" : "assets/icons/ic_faq_expand.png",
                    height: 20,
                    width: 20,
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginMedium,
              vertical: ThemeColors.marginSmall,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(
                  ThemeColors.cornerRadiusRegular,
                ),
                bottomRight: Radius.circular(
                  ThemeColors.cornerRadiusRegular,
                ),
              ),
              color: theme.colorScheme.colorBackgroundButton,
            ),
            height: widget.isExpanded ? null : 0.0,
            child: AnimatedOpacity(
              opacity: widget.isExpanded ? 1 : 0,
              duration: const Duration(milliseconds: 500),
              child: Html(
                data: widget.faqItem.details,
                style: {
                  "body": CommonTextStyle.htmlBodyMedium.copyWith(
                    color: Theme.of(context).colorScheme.colorTextBody,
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
