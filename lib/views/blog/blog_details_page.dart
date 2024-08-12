import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/blog.dart';
import 'package:share_plus/share_plus.dart';

import '../../theme/style.dart';

class BlogDetailsPage extends StatefulWidget {
  final Blog blog;

  const BlogDetailsPage({super.key, required this.blog});

  @override
  State<BlogDetailsPage> createState() => _BlogDetailsPageState();
}

class _BlogDetailsPageState extends State<BlogDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeColors.colorBackground,
        title: Text(
          "Blog Details",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: ThemeColors.backArrowSize,
            Icons.arrow_back_ios,
            color: ThemeColors.colorSecondary,
          ),
        ),
      ),
      backgroundColor: ThemeColors.colorBackground,
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              CachedNetworkImage(
                imageUrl: widget.blog.imagePath!,
                placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
                errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
                imageBuilder: (context, imageProvider) {
                  return FutureBuilder<ImageInfo>(
                    future: _getImageInfo(imageProvider),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        double aspectRatio = snapshot.data!.image.width / snapshot.data!.image.height;
                        return AspectRatio(
                          aspectRatio: aspectRatio,
                          child: Image(
                            image: imageProvider,
                            fit: BoxFit.contain,
                          ),
                        );
                      } else {
                        return Image.asset("assets/images/image_placeholder.png");
                      }
                    },
                  );
                },
              ),
              SizedBox(
                height: ThemeColors.marginRegular,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ThemeColors.marginRegular,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.blog.title!,
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(
                      height: ThemeColors.marginSmall,
                    ),
                    Container(
                      width: double.infinity,
                      height: 1.5,
                      color: ThemeColors.colorViewBackground,
                    ),
                    SizedBox(
                      height: ThemeColors.marginSmall,
                    ),
                    Html(
                      data: widget.blog.details!,
                      style: {
                        "body": htmlTextStyle.copyWith(
                          fontSize: FontSize(
                            ThemeColors.textSizeSmall,
                          ),
                          color: ThemeColors.colorTextPrimary,
                        ),
                      },
                    ),
                    SizedBox(
                      height: ThemeColors.marginRegular,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          _shareBlog(blogUrl: widget.blog.detailsUrl!);
                        },
                        style: ButtonStyle(
                          side: WidgetStateProperty.all(
                            BorderSide(
                              color: ThemeColors.colorBorder,
                              width: 1.5,
                            ), // Border color and width
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ThemeColors.cornerRadiusRegular,
                              ), // Border radius
                            ),
                          ),
                        ),
                        child: Text(
                          "Social Share",
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: ThemeColors.marginExtraLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<ImageInfo> _getImageInfo(ImageProvider imageProvider) async {
    final Completer<ImageInfo> completer = Completer();
    final ImageStream stream = imageProvider.resolve(const ImageConfiguration());
    final ImageStreamListener listener = ImageStreamListener((ImageInfo info, bool synchronousCall) {
      completer.complete(info);
    });
    stream.addListener(listener);
    return completer.future;
  }

  void _shareBlog({required String blogUrl}) {
    Share.share(blogUrl);
  }
}
