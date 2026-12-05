import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';

class CommunityShareSheet extends StatelessWidget {
  const CommunityShareSheet({
    super.key,
    required this.postId,
    required this.postDescription,
  });

  final String postId;
  final String postDescription;

  static Future<void> show(
    BuildContext context, {
    required String postId,
    required String postDescription,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => CommunityShareSheet(
        postId: postId,
        postDescription: postDescription,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final appState = AppStateScope.of(context);
    final ar = appState.isArabicHint;

    final targets = [
      _ShareTarget(
        label: AppStrings.byBool(ar, 'Whatsapp', 'واتساب'),
        assetPath: AppAssets.shareWhatsapp,
      ),
      _ShareTarget(
        label: AppStrings.byBool(ar, 'Messenger', 'ماسنجر'),
        assetPath: AppAssets.shareMessenger,
      ),
      _ShareTarget(
        label: AppStrings.byBool(ar, 'Telegram', 'تيليجرام'),
        assetPath: AppAssets.shareTelegram,
      ),
      _ShareTarget(
        label: AppStrings.byBool(ar, 'TikTok', 'تيك توك'),
        assetPath: AppAssets.shareTiktok,
      ),
      _ShareTarget(
        label: AppStrings.byBool(ar, 'Nearby\nShare', 'مشاركة\nقريبة'),
        assetPath: AppAssets.shareNearby,
      ),
      _ShareTarget(
        label: AppStrings.byBool(ar, 'Copy Link', 'نسخ الرابط'),
        assetPath: AppAssets.shareCopy,
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderSubtle,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            AppStrings.byBool(ar, 'Share with', 'مشاركة عبر'),
            style: AppTextStyles.cardTitle.copyWith(
              color: isDark ? AppColors.white : AppColors.secondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.byBool(ar, 'Select an app to share', 'اختر تطبيقًا للمشاركة'),
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: targets.map((target) {
              return Expanded(
                child: InkWell(
                  onTap: () {
                    appState.incrementSharePost(postId);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            target.assetPath == AppAssets.shareCopy
                                ? AppStrings.byBool(
                                    ar,
                                    'Hazard link copied to clipboard!',
                                    'تم نسخ رابط البلاغ!',
                                  )
                                : AppStrings.byBool(
                                    ar,
                                    'Shared road update via ${target.label.replaceAll('\n', ' ')}',
                                    'تمت المشاركة عبر ${target.label.replaceAll('\n', ' ')}',
                                  ),
                          ),
                        ),
                      );
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      children: [
                        Image.asset(
                          target.assetPath,
                          width: 42,
                          height: 42,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          target.label,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 10,
                            color: isDark
                                ? AppColors.white
                                : AppColors.darkInk,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _ShareTarget {
  const _ShareTarget({required this.label, required this.assetPath});

  final String label;
  final String assetPath;
}
