import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shimmer/shimmer.dart';

class OptimizedImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const OptimizedImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: AppColors.lightGrey,
        highlightColor: Colors.white,
        child: Container(color: AppColors.lightGrey),
      ),
      errorWidget: (context, url, error) => Container(
        color: AppColors.lightGrey,
        child: const Icon(Iconsax.gallery_slash),
      ),
      fadeInDuration: 300.milliseconds,
      memCacheHeight: (height ?? 200).toInt(),
      memCacheWidth: (width ?? 200).toInt(),
    );
  }
}
