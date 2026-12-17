import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/model/blog.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:share_plus/share_plus.dart';

import '../../theme/dimens.dart';

class BlogDetailsPage extends StatefulWidget {
  final Blog blog;

  const BlogDetailsPage({super.key, required this.blog});

  @override
  State<BlogDetailsPage> createState() => _BlogDetailsPageState();
}

class _BlogDetailsPageState extends State<BlogDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Blog Details",
          style: theme.textTheme.displayMedium,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          splashRadius: 20,
          icon: Icon(
            size: Dimens.backArrowSize,
            Icons.arrow_back_ios,
            color: theme.colorScheme.colorPrimary,
          ),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: Dimens.marginMedium,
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
              const SizedBox(
                height: Dimens.marginRegular,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.marginRegular,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.blog.title!,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    Container(
                      width: double.infinity,
                      height: 1.5,
                      color: theme.colorScheme.colorTextDisabled,
                    ),
                    const SizedBox(
                      height: Dimens.marginSmall,
                    ),
                    Html(
                      data: widget.blog.details!,
                      style: {
                        "body": CommonTextStyle.htmlBodyMedium.copyWith(
                          color: theme.colorScheme.colorTextBody,
                        ),
                      },
                    ),
                    const SizedBox(
                      height: Dimens.marginRegular,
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
                              color: theme.colorScheme.colorTextDisabled,
                              width: 1.5,
                            ), // Border color and width
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                Dimens.cornerRadiusRegular,
                              ), // Border radius
                            ),
                          ),
                        ),
                        child: Text(
                          "Social Share",
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: Dimens.marginExtraLarge,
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
    SharePlus.instance.share(ShareParams(uri: Uri.parse(blogUrl)));
  }
}
