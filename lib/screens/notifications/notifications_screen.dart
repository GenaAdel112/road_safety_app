import 'package:flutter/material.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/widgets/notification_card.dart';
import 'package:road_safety_app/widgets/road_safety_app_bar.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final ar = appState.isArabicHint;
    final items = appState.notifications;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const RoadSafetyAppBar(showNotificationBell: false),
            ScreenBackHeader(
              title: AppStrings.notifications(ar),
              titleColor: AppColors.titleGold,
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 18),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return NotificationCard(
                    item: item,
                    isArabic: ar,
                    onTap: () {
                      appState.markNotificationRead(item.id);
                      Navigator.pushNamed(
                        context,
                        AppRoutes.notificationsDetailed,
                        arguments: item.id,
                      );
                    },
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
