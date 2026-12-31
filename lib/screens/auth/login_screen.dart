import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_text_field.dart';
import '../../data/mock/login_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../walkthrough/walkthrough.dart';

/// Login (Figma: "6. Sign in - Empty" 15893:3919 / "7. Sign in - Filled" 15893:3900).
/// Empty and filled are the same screen; filled = after the user types.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.prefilled = false});

  /// Pass as route argument to open with the "filled" design values.
  static const prefilledArg = 'prefilled';

  final bool prefilled;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final _email = TextEditingController(text: widget.prefilled ? LoginMock.email : '');
  late final _password = TextEditingController(text: widget.prefilled ? LoginMock.password : '');

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  /// First login after the walkthrough link → guided tutorial on Jobs for You.
  /// New user flow → Jobs for You, no tutorial.
  void _signIn() {
    if (Walkthrough.armed) {
      Walkthrough.start();
      Navigator.of(context).pushReplacementNamed(AppRoutes.jobs);
    } else if (newUserFlow) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.jobs);
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 48),
                        const _Intro(),
                        const SizedBox(height: 56),
                        PmTextField(
                          controller: _email,
                          placeholder: 'Enter your email',
                          icon: PmIcons.sms,
                          iconFilled: PmIcons.smsFilled,
                          keyboardType: TextInputType.emailAddress,
                          autofillHints: const [AutofillHints.email],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        PmTextField(
                          controller: _password,
                          placeholder: 'Enter your password',
                          icon: PmIcons.lock,
                          iconFilled: PmIcons.lockFilled,
                          isPassword: true,
                          autofillHints: const [AutofillHints.password],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {},
                            child: Text('Forgot password?', style: AppTextStyles.linkSmall),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        ShadButton(
                          width: double.infinity,
                          height: 48,
                          backgroundColor: AppColors.primary600,
                          hoverBackgroundColor: AppColors.primary700,
                          pressedBackgroundColor: AppColors.primary700,
                          decoration: ShadDecoration(
                            border: ShadBorder.all(radius: BorderRadius.circular(56)),
                          ),
                          onPressed: _signIn,
                          child: Text('Sign In', style: AppTextStyles.bodyMediumMedium),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        const _OrDivider(),
                        const SizedBox(height: AppSpacing.xl),
                        Center(child: _GoogleButton(onTap: () {})),
                        const Spacer(),
                        const SizedBox(height: AppSpacing.lg),
                        const _SignUpPrompt(),
                        const SizedBox(height: 11),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset('assets/images/brand/logomark_64.svg', width: 64, height: 64),
        const SizedBox(height: AppSpacing.lg),
        Text('Log in', style: AppTextStyles.headingH4),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          width: 306,
          child: Text(
            'Velkommen tilbage! Indtast venligst dine oplysninger.',
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    Widget line() =>
        Expanded(child: SvgPicture.asset(PmIcons.dividerLine, height: 1, fit: BoxFit.fill));
    return Row(
      children: [
        line(),
        const SizedBox(width: AppSpacing.sm),
        Text(
          'or sign in with',
          style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey500),
        ),
        const SizedBox(width: AppSpacing.sm),
        line(),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey200),
          borderRadius: BorderRadius.circular(40),
        ),
        child: const PmIcon(PmIcons.google, size: 22),
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  const _SignUpPrompt();

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600);
    return Text.rich(
      textAlign: TextAlign.center,
      TextSpan(
        children: [
          TextSpan(text: 'Don’t have an account? ', style: base),
          TextSpan(
            text: 'Sign up',
            style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.blueDark),
          ),
        ],
      ),
    );
  }
}
