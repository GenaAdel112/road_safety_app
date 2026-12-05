import 'package:flutter/material.dart';
import 'package:road_safety_app/constants/app_assets.dart';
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


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    AppStateScope.of(context).login(
      identifier: _identifierController.text,
      password: _passwordController.text,
    );
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.mainShell,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ar = AppStateScope.of(context).isArabicHint;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenBackHeader(
              title: AppStrings.hello(ar),
              titleColor: AppColors.primary,
              backIconColor: AppColors.primary,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            AppStrings.welcome(ar),
                            style: AppTextStyles.pageTitle.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Image.asset(
                            AppAssets.smileEmoji,
                            width: 28,
                            height: 28,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      AuthFormField(
                        label: AppStrings.emailOrPhone(ar),
                        hintText: 'Example@gmail.com',
                        controller: _identifierController,
                        validator: (v) => AppValidators.validateEmailOrPhone(
                          v,
                          isArabic: ar,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AuthFormField(
                        label: AppStrings.password(ar),
                        hintText: '*************',
                        controller: _passwordController,
                        isPassword: true,
                        validator: (v) => AppValidators.validatePassword(
                          v,
                          isArabic: ar,
                          minLength: 4,
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.forgetPassword,
                          ),
                          child: Text(
                            AppStrings.forgetPassword(ar),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 96),
                      Center(
                        child: AppButton(
                          label: AppStrings.login(ar),
                          width: 210,
                          onPressed: _submit,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: SocialAuthRow(
                          onProviderTap: (provider) =>
                              completeSocialAuth(context, provider),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Center(
                        child: AuthFooterLink(
                          prefixText: AppStrings.dontHaveAccount(ar),
                          actionText: AppStrings.signUp(ar),
                          onTap: () => Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.signUp,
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
