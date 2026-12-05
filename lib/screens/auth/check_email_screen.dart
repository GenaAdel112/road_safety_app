import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/widgets/auth_helpers.dart';


class CheckEmailScreen extends StatefulWidget {
  const CheckEmailScreen({super.key});

  @override
  State<CheckEmailScreen> createState() => _CheckEmailScreenState();
}

class _CheckEmailScreenState extends State<CheckEmailScreen> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _confirmCode() {
    final ar = AppStateScope.of(context).isArabicHint;
    final code = _controllers.map((c) => c.text.trim()).join();
    if (code.length < 6) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              AppStrings.byBool(
                ar,
                'Enter 6 digits (tip: enter 000000 to preview Code Failed).',
                'أدخل 6 أرقام (جرب 000000 لمعاينة حالة فشل الرمز).',
              ),
            ),
          ),
        );
      return;
    }
    if (code == '000000') {
      Navigator.pushNamed(context, AppRoutes.checkEmailFailed);
    } else {
      Navigator.pushNamed(context, AppRoutes.checkEmailSuccess);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ar = AppStateScope.of(context).isArabicHint;

    return CheckEmailTemplate(
      otpSlotBuilder: (index) {
        return RecessedOtpCapsule(
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTextStyles.sectionTitle.copyWith(
              color: isDark ? AppColors.white : AppColors.secondary,
            ),
            decoration: const InputDecoration(
              counterText: '',
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else if (value.isEmpty && index > 0) {
                _focusNodes[index - 1].requestFocus();
              }
            },
          ),
        );
      },
      onConfirmPressed: _confirmCode,
      onResendPressed: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppStrings.byBool(
                  ar,
                  'Verification code re-sent to your email.',
                  'تمت إعادة إرسال رمز التحقق إلى بريدك الإلكتروني.',
                ),
              ),
            ),
          );
      },
    );
  }
}
