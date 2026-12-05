import 'package:flutter/material.dart';
import 'package:road_safety_app/l10n/app_strings.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/state/app_state.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';
import 'package:road_safety_app/utils/app_validators.dart';
import 'package:road_safety_app/widgets/app_buttons.dart';
import 'package:road_safety_app/widgets/app_text_fields.dart';
import 'package:road_safety_app/widgets/auth_helpers.dart';
import 'package:road_safety_app/widgets/road_safety_app_bar.dart';


class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.pushNamed(context, AppRoutes.checkEmail);
  }

  @override
  Widget build(BuildContext context) {
    final ar = AppStateScope.of(context).isArabicHint;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: AppStrings.forgetPasswordTitle(ar),
              titleColor: AppColors.primary,
              backIconColor: AppColors.primary,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.resetPassword(ar),
                        style: AppTextStyles.pageTitle.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 18),
                      AuthFormField(
                        label: AppStrings.oldPassword(ar),
                        hintText: '*************',
                        controller: _oldPasswordController,
                        isPassword: true,
                        validator: (v) => AppValidators.validateRequired(
                          v,
                          emptyMessage: AppStrings.byBool(
                            ar,
                            'Enter your current password',
                            'أدخل كلمة المرور الحالية',
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      AuthFormField(
                        label: AppStrings.newPassword(ar),
                        hintText: '*************',
                        controller: _newPasswordController,
                        isPassword: true,
                        validator: (v) =>
                            AppValidators.validatePassword(v, isArabic: ar),
                      ),
                      const SizedBox(height: 14),
                      AuthFormField(
                        label: AppStrings.confirmNewPassword(ar),
                        hintText: '*************',
                        controller: _confirmController,
                        isPassword: true,
                        validator: (v) => v != _newPasswordController.text
                            ? AppStrings.byBool(
                                ar,
                                'Passwords do not match',
                                'كلمتا المرور غير متطابقتين',
                              )
                            : null,
                      ),
                      const SizedBox(height: 14),
                      AuthFormField(
                        label: AppStrings.yourEmail(ar),
                        hintText: 'Example@gmail.com',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) =>
                            AppValidators.validateEmail(v, isArabic: ar),
                      ),
                      const SizedBox(height: 28),
                      Center(
                        child: AppButton(
                          label: AppStrings.sendEmailVerification(ar),
                          width: 225,
                          onPressed: _submit,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Center(
                        child: AuthFooterLink(
                          prefixText: AppStrings.rememberedPassword(ar),
                          actionText: AppStrings.login(ar),
                          onTap: () => Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.login,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
