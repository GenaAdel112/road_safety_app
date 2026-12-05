import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';

class CreatePostGallerySheet extends StatelessWidget {
  const CreatePostGallerySheet({super.key});

  static Future<String?> show(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CreatePostGallerySheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ar = AppStateScope.of(context).isArabicHint;

    return Container(
      height: MediaQuery.of(context).size.height * 0.52,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderSubtle,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const SizedBox(width: 32),
              Expanded(
                child: Text(
                  AppStrings.byBool(
                    ar,
                    'Select From Gallary',
                    'اختر من المعرض',
                  ),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.buttonText.copyWith(
                    color: isDark ? AppColors.white : AppColors.secondary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.close,
                  color: isDark ? AppColors.white : AppColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              itemCount: AppAssets.galleryPhotos.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
              ),
              itemBuilder: (context, index) {
                final path = AppAssets.galleryPhotos[index];
                return InkWell(
                  onTap: () => Navigator.pop(context, path),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.asset(path, fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
