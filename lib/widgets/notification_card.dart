import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
import 'package:road_safety_app/constants/app_dimensions.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/models/notification_model.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';

/// Shared circular notification icon used on compact & expanded cards.
class NotificationBadgeIcon extends StatelessWidget {
  const NotificationBadgeIcon({super.key, required this.category});

  final NotificationCategory category;

  @override
  Widget build(BuildContext context) {
    final String assetPath;
    final Color bgColor;
    switch (category) {
      case NotificationCategory.approved:
        assetPath = AppAssets.iconNotifCheck;
        bgColor = AppColors.softYellowCircle;
      case NotificationCategory.routeAlert:
        assetPath = AppAssets.iconNotifRoute;
        bgColor = AppColors.accentYellow;
      case NotificationCategory.milestone:
        assetPath = AppAssets.iconNotifStar;
        bgColor = AppColors.accentYellow;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(11),
      child: Image.asset(assetPath),
    );
  }
}

/// Reusable notification card supporting both compact list view & expanded detail view.
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.item,
    required this.isArabic,
    this.isExpanded = false,
    this.onTap,
    this.onRelatedHazardTap,
  });

  final NotificationModel item;
  final bool isArabic;
  final bool isExpanded;
  final VoidCallback? onTap;
  final VoidCallback? onRelatedHazardTap;

  String _localizedTitle() {
    if (!isArabic) return item.title;
    return switch (item.id) {
      'notif_1' => 'تم اعتماد البلاغ',
      'notif_2' => 'مسار أكثر أمانًا قريب',
      _ => 'إنجاز جديد',
    };
  }

  String _localizedSummary() {
    if (!isArabic) return item.summary;
    return switch (item.id) {
      'notif_1' => 'تم التحقق من بلاغ الحفرة في طريق النصر.',
      'notif_2' => 'تم رصد حفرة عالية الخطورة على بعد 180 مترًا.',
      _ => 'ساعدت بلاغاتك أكثر من 500 سائق قريب منك.',
    };
  }

  String _localizedDetails() {
    if (!isArabic) return item.detailedBody ?? item.summary;
    return switch (item.id) {
      'notif_1' =>
        'اجتاز بلاغ الحفرة في طريق النصر فحص الرؤية الحاسوبية وتأكيدات السائقين، وأصبح ظاهرًا الآن على خريطة المخاطر المباشرة.',
      'notif_2' =>
        'تم التحقق من وجود حفرة شديدة الخطورة على بعد 180 مترًا في نجع الكرور. يُنصح بالانتقال إلى حارة الكورنيش الموازية أو تخفيف السرعة قبل التقاطع.',
      _ =>
        'ساهمت بلاغاتك الموثقة وتنبيهات المجتمع في تحذير أكثر من 500 سائق في أسوان هذا الشهر، مما رفع نقاط التأثير الخاصة بك.',
    };
  }

  String _localizedTime() {
    if (!isArabic) return isExpanded ? '${item.timeAgo} ago' : item.timeAgo;
    return switch (item.timeAgo) {
      '5 min' => isExpanded ? 'منذ 5 دقائق' : '5 د',
      '12 min' => isExpanded ? 'منذ 12 دقيقة' : '12 د',
      _ => isExpanded ? 'منذ يوم واحد' : '1 يوم',
    };
  }

  String _localizedSeverity() {
    if (!isArabic) return item.severityLabel ?? 'HIGH DANGER';
    return switch (item.category) {
      NotificationCategory.approved => 'بلاغ موثّق',
      NotificationCategory.routeAlert => 'خطورة عالية',
      NotificationCategory.milestone => 'تأثير السائق',
    };
  }

  String _localizedRelatedTitle() {
    if (!isArabic) return item.relatedHazardTitle ?? 'Pothole · Nagaa Al Karur';
    return switch (item.id) {
      'notif_1' => 'حفرة · طريق النصر',
      'notif_2' => 'حفرة · نجع الكرور',
      _ => '259 نقطة · مساهم مستوى 8',
    };
  }

  String _localizedRelatedMeta() {
    if (!isArabic) return item.relatedHazardMeta ?? '96% AI confidence · 180 m';
    return switch (item.id) {
      'notif_1' => 'ثقة الذكاء الاصطناعي 95% · معتمد',
      'notif_2' => 'ثقة الذكاء الاصطناعي 96% · 180 م',
      _ => '12 خطرًا موثّقًا · مساعدة +500 سائق',
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (!isExpanded) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : AppColors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderMedium,
            ),
          ),
          child: Row(
            children: [
              NotificationBadgeIcon(category: item.category),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _localizedTitle(),
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.white : AppColors.darkInk,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(_localizedSummary(), style: AppTextStyles.bodySmall),
                    const SizedBox(height: 6),
                    Text(
                      _localizedTime(),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.goldMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXLCard),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderMedium,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              NotificationBadgeIcon(category: item.category),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _localizedTitle(),
                      style: AppTextStyles.cardTitle.copyWith(
                        color: isDark ? AppColors.white : AppColors.darkInk,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _localizedTime(),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.goldMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _localizedDetails(),
            style: AppTextStyles.bodyRegular.copyWith(
              color: isDark ? AppColors.white : AppColors.darkInk,
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: onRelatedHazardTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.scaffoldDark
                    : AppColors.communitySurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark
                      ? AppColors.borderDark
                      : AppColors.borderMedium,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _localizedSeverity(),
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.deleteBorder,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _localizedRelatedTitle(),
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.white
                                : AppColors.darkInk,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _localizedRelatedMeta(),
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.deleteBorder,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                AppStrings.byBool(isArabic, 'Tap card to collapse', 'اضغط للطي'),
                style: AppTextStyles.caption,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
