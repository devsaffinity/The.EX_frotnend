import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/data_uri_image.dart';

class HomeSpeakerCard extends StatelessWidget {
  final String imagePath;
  final String imageUrl;
  final String label;
  final String name;
  final String role;
  final VoidCallback? onTap;

  const HomeSpeakerCard({
    super.key,
    required this.imagePath,
    this.imageUrl = '',
    required this.label,
    required this.name,
    required this.role,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: context.wp(0.73),
        padding: EdgeInsets.all(context.wp(0.022)),
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFF4F5FA)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: DataUriImage.isDataImage(imageUrl)
                  ? DataUriImage(
                      uri: imageUrl,
                      width: context.wp(0.19),
                      height: context.hp(0.102),
                      fallback: Image.asset(
                        imagePath,
                        width: context.wp(0.19),
                        height: context.hp(0.102),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Parse.isUsableImageUrl(imageUrl)
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      width: context.wp(0.19),
                      height: context.hp(0.102),
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Image.asset(
                        imagePath,
                        width: context.wp(0.19),
                        height: context.hp(0.102),
                        fit: BoxFit.cover,
                      ),
                      errorWidget: (_, __, ___) => Image.asset(
                        imagePath,
                        width: context.wp(0.19),
                        height: context.hp(0.102),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      imagePath,
                      width: context.wp(0.19),
                      height: context.hp(0.102),
                      fit: BoxFit.cover,
                    ),
            ),
            SizedBox(width: context.wp(0.03)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(0.026),
                      vertical: context.hp(0.006),
                    ),
                    decoration: BoxDecoration(
                      color: context.palette.surface,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        SvgPicture.asset(
                          AppAssets.mic,
                          width: context.wp(0.032),
                          height: context.wp(0.032),
                        ),
                        SizedBox(width: context.wp(0.012)),
                        AppTextWidget(
                          label,
                          fontSize: context.sp(0.02),
                          fontWeight: FontWeight.w300,
                          color: context.palette.textPrimary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(0.007)),
                  AppTextWidget(
                    name,
                    fontSize: context.sp(0.027),
                    fontWeight: FontWeight.w500,
                    color: context.palette.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: context.hp(0.002)),
                  AppTextWidget(
                    role,
                    fontSize: context.sp(0.0215),
                    color: context.palette.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    height: 1.3,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      AppTextWidget(
                        AppStrings.viewProfile,
                        fontSize: context.sp(0.0235),
                        fontWeight: FontWeight.w500,
                        color: context.palette.navy,
                      ),
                      SizedBox(width: context.wp(0.012)),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: context.wp(0.032),
                        color: context.palette.navy,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
