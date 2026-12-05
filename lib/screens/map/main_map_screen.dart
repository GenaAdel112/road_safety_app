import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/models/hazard_model.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/screens/map/map_hazard_details_sheet.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/app_buttons.dart';
import 'package:road_safety_app/widgets/hazard_pin_widget.dart';
import 'package:road_safety_app/widgets/map_filter_bar.dart';

class MainMapScreen extends StatefulWidget {
  const MainMapScreen({super.key});

  @override
  State<MainMapScreen> createState() => _MainMapScreenState();
}

class _MainMapScreenState extends State<MainMapScreen> {
  String _selectedFilterKey = 'near_me';

  List<HazardModel> _filteredHazards(List<HazardModel> hazards) {
    return hazards.where((h) {
      return switch (_selectedFilterKey) {
        'potholes' => h.type.toLowerCase().contains('pothole'),
        'speed_bump' => h.type.toLowerCase().contains('speed'),
        _ => true,
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final ar = appState.isArabicHint;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final visibleHazards = _filteredHazards(appState.hazards);

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              AppAssets.mapAswan,
              fit: BoxFit.cover,
            ),
            ...visibleHazards.map((hazard) {
              return Positioned(
                left: constraints.maxWidth * hazard.mapPosition.dx - 16,
                top: constraints.maxHeight * hazard.mapPosition.dy - 20,
                child: HazardPinWidget(
                  isHighSeverity: hazard.isHighSeverity,
                  onTap: () => MapHazardDetailsSheet.show(
                    context,
                    hazard: hazard,
                  ),
                ),
              );
            }),
            Positioned(
              left: 0,
              right: 0,
              top: 12,
              child: MapFilterBar(
                selectedKey: _selectedFilterKey,
                onSelected: (k) => setState(() => _selectedFilterKey = k),
              ),
            ),
            Positioned(
              right: 12,
              top: 64,
              child: Column(
                children: [
                  _MapCircleAction(
                    tooltip: AppStrings.liveDetectionResult(ar),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.liveDetection,
                    ),
                    child: const Icon(
                      Icons.add_a_photo_outlined,
                      size: 20,
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _MapCircleAction(
                    tooltip: AppStrings.selectDirectionRoute(ar),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.directionRoute,
                    ),
                    child: Image.asset(
                      AppAssets.iconDirection,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 14,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () {
                      if (visibleHazards.isNotEmpty) {
                        MapHazardDetailsSheet.show(
                          context,
                          hazard: visibleHazards.first,
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.cardDark : AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark
                              ? AppColors.borderDark
                              : AppColors.secondary,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.byBool(
                              ar,
                              '${visibleHazards.length} hazards nearby',
                              '${visibleHazards.length} مخاطر قريبة منك',
                            ),
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: isDark
                                  ? AppColors.white
                                  : AppColors.darkInk,
                            ),
                          ),
                          Text(
                            AppStrings.byBool(
                              ar,
                              'Community Posts · Nagaa Al Karur',
                              'منشورات المجتمع · نجع الكرور',
                            ),
                            style: AppTextStyles.caption,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  AppButton(
                    label: '+  ${AppStrings.reportHazard(ar)}',
                    height: 42,
                    borderRadius: 14,
                    variant: AppButtonVariant.blackPill,
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.reportHazard),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MapCircleAction extends StatelessWidget {
  const _MapCircleAction({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borderSubtle),
        ),
        elevation: 2,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 38,
            height: 34,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
