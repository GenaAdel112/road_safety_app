import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/app_buttons.dart';
import 'package:road_safety_app/widgets/hazard_pin_widget.dart';
import 'package:road_safety_app/widgets/map_filter_bar.dart';
import 'package:road_safety_app/widgets/road_safety_app_bar.dart';
import 'package:road_safety_app/widgets/road_safety_bottom_nav.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  String _selectedFilterKey = 'near_me';

  void _backToDirectionRoute() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.directionRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final ar = appState.isArabicHint;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const RoadSafetyAppBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        AppAssets.mapAlertRoute,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        left: constraints.maxWidth * 0.47,
                        top: constraints.maxHeight * 0.28,
                        child: const HazardPinWidget(isHighSeverity: true),
                      ),
                      Positioned(
                        left: constraints.maxWidth * 0.44,
                        top: constraints.maxHeight * 0.65,
                        child: const HazardPinWidget(isHighSeverity: false),
                      ),
                      // Back button matching other screens + Filter chips
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 10,
                        child: Row(
                          children: [
                            const SizedBox(width: 8),
                            Material(
                              color: isDark
                                  ? AppColors.cardDark
                                  : AppColors.white,
                              shape: const CircleBorder(),
                              elevation: 2,
                              child: IconButton(
                                tooltip: AppStrings.selectDirectionRoute(ar),
                                onPressed: _backToDirectionRoute,
                                icon: Icon(
                                  Icons.chevron_left,
                                  size: 26,
                                  color: isDark
                                      ? AppColors.white
                                      : AppColors.secondary,
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 36,
                                  minHeight: 36,
                                ),
                              ),
                            ),
                            Expanded(
                              child: MapFilterBar(
                                selectedKey: _selectedFilterKey,
                                onSelected: (k) =>
                                    setState(() => _selectedFilterKey = k),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // SLOW DOWN Alert card
                      Positioned(
                        left: 16,
                        right: 16,
                        top: 58,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.cardDark : AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.borderLight),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x40000000),
                                offset: Offset(0, 5),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                AppAssets.sirenAlert,
                                width: 58,
                                height: 58,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      AppStrings.slowDown(ar),
                                      style: AppTextStyles.cardTitle.copyWith(
                                        fontSize: 16,
                                        color: isDark
                                            ? AppColors.white
                                            : AppColors.darkInk,
                                      ),
                                    ),
                                    Text(
                                      AppStrings.hazardDetected(ar),
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        color: isDark
                                            ? AppColors.white
                                            : AppColors.darkInk,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Blue route ETA pill
                      Positioned(
                        left: constraints.maxWidth * 0.49,
                        top: constraints.maxHeight * 0.48,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.routeBlue,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.directions_car,
                                    size: 13,
                                    color: AppColors.white,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    AppStrings.byBool(ar, '3 min', '3 د'),
                                    style: const TextStyle(
                                      fontFamily: AppTextStyles.fontFamily,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                AppStrings.byBool(ar, '1.1 km', '1.1 كم'),
                                style: const TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  fontSize: 11,
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        right: 18,
                        bottom: 14,
                        child: AppButton(
                          label: '+  ${AppStrings.reportHazard(ar)}',
                          height: 42,
                          borderRadius: 14,
                          variant: AppButtonVariant.blackPill,
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.reportHazard,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: RoadSafetyBottomNav(
          currentIndex: 1,
          onTap: (index) {
            appState.setTabIndex(index);
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.mainShell,
              (_) => false,
              arguments: index,
            );
          },
        ),
      ),
    );
  }
}
