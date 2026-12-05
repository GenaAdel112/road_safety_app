import 'package:flutter/material.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/auth_helpers.dart';


class CheckEmailFailedScreen extends StatelessWidget {
  const CheckEmailFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ar = AppStateScope.of(context).isArabicHint;

    return CheckEmailTemplate(
      statusMessage: AppStrings.codeFailed(ar),
      statusColor: AppColors.logoutRed,
      otpSlotBuilder: (index) => RecessedOtpCapsule(
        isHighlighted: index == 2,
        child: index <= 2
            ? Text(
                '#',
                style: AppTextStyles.pageTitle.copyWith(
                  color: isDark ? AppColors.white : AppColors.mutedSlate,
                ),
              )
            : const SizedBox.shrink(),
      ),
      onConfirmPressed: () => Navigator.pop(context),
      onResendPressed: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppStrings.byBool(
                  ar,
                  'New 6-digit code sent!',
                  'تم إرسال رمز جديد مكون من 6 أرقام!',
                ),
              ),
            ),
          );
        Navigator.pop(context);
      },
    );
  }
}
