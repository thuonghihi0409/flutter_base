import 'package:demo/generated/assets.gen.dart';
import 'package:demo/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/style/app_colors.dart';
import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/custom_toast.dart';
import '../../data/models/auth_state.dart';
import '../../data/models/register_request.dart';
import '../bloc/auth_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _fullNameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fullNameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: const CommonAppBar(title: ""),
      body: Container(
        decoration: BoxDecoration(color: colors.background),
        child: SafeArea(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthRegistrationPending) {
                // Check if message is a localization key
                String message = state.message;
                if (message == 'otpSentToEmail') {
                  message = AppLocalizations.of(context)!.otpSentToEmail;
                } else if (message == 'passwordRecoveryEmailSent') {
                  message = AppLocalizations.of(
                    context,
                  )!.passwordRecoveryEmailSent;
                } else if (message == 'otpVerificationSuccess') {
                  message = AppLocalizations.of(
                    context,
                  )!.otpVerificationSuccess;
                } else if (message == 'passwordResetSuccess') {
                  message = AppLocalizations.of(context)!.passwordResetSuccess;
                }
                CustomToast.showSuccess(context, message);
                // Navigate to login screen after successful registration
                Future.delayed(const Duration(seconds: 1), () {
                  if (context.mounted) {
                    context.go('/login');
                  }
                });
              } else if (state is AuthRegistrationSuccess) {
                // Check if message is a localization key
                String message = state.message;
                if (message == 'otpSentToEmail') {
                  message = AppLocalizations.of(context)!.otpSentToEmail;
                } else if (message == 'passwordRecoveryEmailSent') {
                  message = AppLocalizations.of(
                    context,
                  )!.passwordRecoveryEmailSent;
                } else if (message == 'otpVerificationSuccess') {
                  message = AppLocalizations.of(
                    context,
                  )!.otpVerificationSuccess;
                } else if (message == 'passwordResetSuccess') {
                  message = AppLocalizations.of(context)!.passwordResetSuccess;
                }
                CustomToast.showSuccess(context, message);
                // Navigate to login screen after successful registration
                Future.delayed(const Duration(seconds: 1), () {
                  if (context.mounted) {
                    context.go('/login');
                  }
                });
              } else if (state is AuthAuthenticated) {
                CustomToast.showSuccess(
                  context,
                  AppLocalizations.of(context)!.registerSuccess,
                );
                Future.delayed(const Duration(seconds: 1), () {
                  if (context.mounted) {
                    context.go('/login');
                  }
                });
              } else if (state is AuthError) {
                CustomToast.showError(context, state.message);
              }
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Assets.images.svg.clock.svg(height: 80.w, width: 80.w),

                    // App Logo
                    SizedBox(height: 20.h),

                    // Register Title
                    _buildTitle(),
                    SizedBox(height: 40.h),

                    // Full Name Field
                    _buildFullNameField(),

                    SizedBox(height: 24.h),

                    // Email Field
                    _buildEmailField(),

                    SizedBox(height: 24.h),

                    // Password Field
                    _buildPasswordField(),

                    SizedBox(height: 24.h),

                    // Confirm Password Field
                    _buildConfirmPasswordField(),

                    SizedBox(height: 40.h),

                    // Register Button
                    _buildRegisterButton(),

                    SizedBox(height: 40.h),

                    // Login Link
                    _buildLoginLink(),

                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    final colors = context.appColors;
    return Text(
      AppLocalizations.of(context)!.registerAccount,
      style: AppTextStyles.headlineLarge.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.bold,
        fontSize: 32.sp,
      ),
    );
  }

  Widget _buildFullNameField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.fullName,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _fullNameController,
          hintText: AppLocalizations.of(context)!.fullNameHint,
          textInputAction: TextInputAction.next,
          focusNode: _fullNameFocusNode,
          onSubmitted: (_) {
            _emailFocusNode.requestFocus();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.person.svg(
              height: 20,
              width: 20,
              colorFilter: ColorFilter.mode(
                context.appColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.fullNameRequired;
            }

            return null;
          },
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.email,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _emailController,
          hintText: AppLocalizations.of(context)!.emailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          focusNode: _emailFocusNode,
          onSubmitted: (_) {
            _passwordFocusNode.requestFocus();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.sms.svg(
              height: 20,
              width: 20,
              colorFilter: ColorFilter.mode(
                context.appColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.emailRequired;
            }
            if (!RegExp(
              '^[a-zA-Z0-9.!#\$%&\\\'*+\\-/=?^_`{|}~]+@([\\w-]+\\.)+[\\w-]{2,4}\$',
            ).hasMatch(value)) {
              return AppLocalizations.of(context)!.emailInvalidFormat;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mật khẩu',
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _passwordController,
          hintText: AppLocalizations.of(context)!.passwordHint,
          focusNode: _passwordFocusNode,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) {
            _confirmPasswordFocusNode.requestFocus();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.unlock.svg(
              height: 20,
              width: 20,
              colorFilter: ColorFilter.mode(
                context.appColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: context.appColors.textTertiary,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.passwordRequired;
            }
            if (value.length < 8) {
              return AppLocalizations.of(context)!.passwordMinLength;
            }
            if (!RegExp(r'[A-Z]').hasMatch(value)) {
              return AppLocalizations.of(context)!.passwordUppercaseMessage;
            }
            if (!RegExp(r'[a-z]').hasMatch(value)) {
              return AppLocalizations.of(context)!.passwordLowercaseMessage;
            }
            if (!RegExp(r'[0-9]').hasMatch(value)) {
              return AppLocalizations.of(context)!.passwordNumberMessage;
            }
            if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
              return AppLocalizations.of(context)!.passwordSpecialCharMessage;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.confirmPassword,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _confirmPasswordController,
          hintText: AppLocalizations.of(context)!.confirmPasswordHint,
          focusNode: _confirmPasswordFocusNode,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) {
            _handleRegister();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.unlock.svg(
              height: 20,
              width: 20,
              colorFilter: ColorFilter.mode(
                context.appColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),
          obscureText: _obscureConfirmPassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
              color: context.appColors.textTertiary,
            ),
            onPressed: () {
              setState(() {
                _obscureConfirmPassword = !_obscureConfirmPassword;
              });
            },
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.confirmPasswordRequired;
            }
            if (value != _passwordController.text) {
              return AppLocalizations.of(context)!.passwordsDoNotMatch;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return CommonButton(
          text: AppLocalizations.of(context)!.registerButton,
          onPressed: state is AuthLoading ? null : _handleRegister,
          size: ButtonSize.large,
          type: ButtonType.primary,
          width: double.infinity,
          isLoading: state is AuthLoading,
        );
      },
    );
  }

  Widget _buildLoginLink() {
    final colors = context.appColors;
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: AppLocalizations.of(context)!.alreadyHaveAccount,
            style: AppTextStyles.bodyLarge.copyWith(
              color: colors.textSecondary,
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: () {
                context.go('/login');
              },
              child: Text(
                AppLocalizations.of(context)!.loginButton,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      final registerRequest = RegisterRequest(
        fullName: _fullNameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
      );

      context.read<AuthBloc>().add(
        AuthRegisterRequested(registerRequest: registerRequest),
      );
    }
  }
}
