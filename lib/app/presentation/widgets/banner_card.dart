import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/banner_model.dart';

class BannerCard extends StatelessWidget {
  final BannerModel banner;
  final VoidCallback? onTap;

  const BannerCard({super.key, required this.banner, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: banner.backgroundColor ?? AppColors.primary,
          image: banner.imageUrl != null
              ? DecorationImage(
                  image: NetworkImage(banner.imageUrl!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: banner.imageUrl == null
            ? Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      banner.title,
                      style: Get.textTheme.headlineMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      banner.description,
                      style: Get.textTheme.bodyLarge!.copyWith(
                        color: Colors.white70,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (banner.buttonText != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: 120,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            banner.buttonText!,
                            style: Get.textTheme.bodySmall!.copyWith(
                              color:
                                  banner.backgroundColor ?? AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              )
            : null,
      ),
    );
  }
}
