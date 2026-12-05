import 'package:flutter/material.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/auth_helpers.dart';


class CheckEmailSuccessScreen extends StatelessWidget {
  const CheckEmailSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ar = AppStateScope.of(context).isArabicHint;

    return CheckEmailTemplate(
      statusMessage: AppStrings.codeSuccess(ar),
      statusColor: AppColors.verifiedGreen,
      otpSlotBuilder: (_) => RecessedOtpCapsule(
        child: Text(
          '#',
          style: AppTextStyles.pageTitle.copyWith(
            color: isDark ? AppColors.white : AppColors.mutedSlate,
          ),
        ),
      ),
      onConfirmPressed: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppStrings.byBool(
                  ar,
                  'Password reset confirmed! You can now log in.',
                  'تم تأكيد إعادة تعيين كلمة المرور! يمكنك تسجيل الدخول الآن.',
                ),
              ),
            ),
          );
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.login,
          (route) => route.settings.name == AppRoutes.welcome,
        );
      },
      onResendPressed: () => Navigator.pop(context),
    );
  }
}
