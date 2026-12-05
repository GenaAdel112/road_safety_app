import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_dimensions.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/app_buttons.dart';
import 'package:road_safety_app/widgets/road_safety_app_bar.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final ar = appState.isArabicHint;
    final favorites = appState.favoriteHazards;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const RoadSafetyAppBar(),
            ScreenBackHeader(
              title: AppStrings.favorites(ar),
              titleColor: AppColors.titleGold,
            ),
            Expanded(
              child: favorites.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.favorite_border_rounded,
                              size: 46,
                              color: AppColors.mutedSlate,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              AppStrings.byBool(
                                ar,
                                'No saved reports yet',
                                'لا توجد بلاغات محفوظة بعد',
                              ),
                              style: AppTextStyles.cardTitle.copyWith(
                                color: isDark
                                    ? AppColors.white
                                    : AppColors.darkInk,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      itemCount: favorites.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 18),
                      itemBuilder: (context, index) {
                        final item = favorites[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                isDark ? AppColors.cardDark : AppColors.white,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusCard,
                            ),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.borderDark
                                  : AppColors.borderMedium,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isDark
                                        ? AppColors.borderDark
                                        : AppColors.borderSubtle,
                                  ),
                                ),
                                child: Text(
                                  AppStrings.byBool(
                                    ar,
                                    'AI verified',
                                    'موثق بالذكاء الاصطناعي',
                                  ),
                                  style: AppTextStyles.caption.copyWith(
                                    color: isDark
                                        ? AppColors.white
                                        : AppColors.darkInk,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                item.localizedDescription(ar),
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: isDark
                                      ? AppColors.white
                                      : AppColors.darkInk,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item.localizedLocation(ar),
                                style: AppTextStyles.bodySmall,
                              ),
                              const SizedBox(height: 16),
                              AppButton(
                                label: AppStrings.byBool(
                                  ar,
                                  'View Post',
                                  'عرض المنشور',
                                ),
                                height: 38,
                                borderRadius: 12,
                                variant: AppButtonVariant.yellowSolid,
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.liveDetection,
                                  arguments: item,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
