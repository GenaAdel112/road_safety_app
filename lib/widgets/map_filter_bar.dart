import 'package:flutter/material.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/widgets/app_buttons.dart';

/// Shared map filter chips bar used by both MainMapScreen and AlertScreen.
class MapFilterBar extends StatelessWidget {
  const MapFilterBar({
    super.key,
    required this.selectedKey,
    required this.onSelected,
  });

  final String selectedKey;
  final ValueChanged<String> onSelected;

  static const List<String> filterKeys = [
    'near_me',
    'potholes',
    'speed_bump',
    'all',
  ];

  static String labelFor(String key, bool ar) {
    return switch (key) {
      'near_me' => AppStrings.byBool(ar, 'Near me', 'بالقرب مني'),
      'potholes' => AppStrings.byBool(ar, 'Potholes', 'حفر'),
      'speed_bump' => AppStrings.byBool(ar, 'Speed bump', 'مطبات'),
      _ => AppStrings.byBool(ar, 'All', 'الكل'),
    };
  }

  @override
  Widget build(BuildContext context) {
    final ar = AppStateScope.of(context).isArabicHint;
    return SizedBox(
      height: 34,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        scrollDirection: Axis.horizontal,
        itemCount: filterKeys.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final key = filterKeys[index];
          return AppFilterChip(
            label: labelFor(key, ar),
            isSelected: selectedKey == key,
            onTap: () => onSelected(key),
          );
        },
      ),
    );
  }
}
