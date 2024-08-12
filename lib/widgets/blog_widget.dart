import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/blog.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

class BlogWidget extends StatelessWidget {
  final Blog blog;
  final VoidCallback onClicked;

  const BlogWidget({super.key, required this.blog, required this.onClicked});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: ThemeColors.marginSmall,
        ),
        child: CustomCard(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                  topRight: Radius.circular(
                    ThemeColors.cornerRadiusRegular,
                  ),
                ),
                child: CachedNetworkImage(
                  height: 200,
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  imageUrl: blog.thumbnailUrl!,
                  placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
                  errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
                ),
              ),
              Container(
                padding: EdgeInsets.all(
                  ThemeColors.marginMedium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      blog.title!,
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginExtraSmall,
                    ),
                    Html(
                      data: blog.details!.length > 200 ? "${blog.details!.substring(0, 200)}..." : blog.details!,
                      style: {
                        "body": htmlTextStyle.copyWith(
                          fontSize: FontSize(
                            ThemeColors.textSizeSmall,
                          ),
                          color: ThemeColors.colorTextPrimary,
                        ),
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
