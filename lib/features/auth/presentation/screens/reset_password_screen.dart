import 'package:demo/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../generated/assets.gen.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/custom_toast.dart';
import '../../data/models/auth_state.dart';
import '../bloc/auth_bloc.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;

  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _otpController.addListener(() {
      setState(() {}); // Trigger rebuild to update button state
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: CommonAppBar(
        title: AppLocalizations.of(context)!.otpVerificationTitle,
      ),
      body: Container(
        decoration: BoxDecoration(color: colors.background),
        child: SafeArea(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthPasswordResetSuccess) {
                CustomToast.showSuccess(context, state.message);
                // Navigate to login screen
                context.go('/login');
              } else if (state is AuthError) {
                CustomToast.showError(context, state.message);
              }
            },
            child: Column(
              children: [
                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 40.h),

                          // Title
                          Text(
                            AppLocalizations.of(context)!.otpVerificationTitle,
                            style: AppTextStyles.headlineLarge.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.bold,
                              fontSize: 28.sp,
                            ),
                          ),

                          SizedBox(height: 8.h),

                          // Subtitle
                          _buildSubtitle(),

                          SizedBox(height: 32.h),

                          // OTP Field
                          _buildOtpField(),

                          SizedBox(height: 24.h),

                          // Password Field
                          _buildPasswordField(),

                          SizedBox(height: 24.h),

                          // Confirm Password Field
                          _buildConfirmPasswordField(),

                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ),
                ),

                // Fixed bottom button
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
                  child: _buildSaveButton(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    // Format email: first 3 characters + ....@gmail.com
    String formattedEmail = _formatEmail(widget.email);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.enterOtpSentToEmail,
          style: AppTextStyles.bodyMedium.copyWith(
            color: context.appColors.textSecondary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          formattedEmail,
          style: AppTextStyles.bodyMedium.copyWith(
            color: context.appColors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatEmail(String email) {
    if (email.length <= 3) return email;

    // Extract the part before @
    int atIndex = email.indexOf('@');
    if (atIndex == -1) return email;

    String localPart = email.substring(0, atIndex);
    String domain = email.substring(atIndex);

    if (localPart.length <= 3) {
      return email;
    }

    return '${localPart.substring(0, 3)}....$domain';
  }

  Widget _buildOtpField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.otpCode,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Pinput(
          length: 6,
          controller: _otpController,
          pinAnimationType: PinAnimationType.fade,
          defaultPinTheme: PinTheme(
            width: 45.w,
            height: 45.h,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              color: colors.inputBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: colors.outline.withOpacity(0.2)),
            ),
            textStyle: AppTextStyles.bodyLarge.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
          ),
          focusedPinTheme: PinTheme(
            width: 45.w,
            height: 45.h,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              color: colors.inputBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: colors.primary, width: 2),
            ),
            textStyle: AppTextStyles.bodyLarge.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
          ),
          errorPinTheme: PinTheme(
            width: 45.w,
            height: 45.h,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              color: colors.inputBackground,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: colors.error, width: 2),
            ),
            textStyle: AppTextStyles.bodyLarge.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
          ),
        ),
        // OTP validation message
        if (_otpController.text.isNotEmpty && _otpController.text.length != 6)
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: Text(
              AppLocalizations.of(context)!.otpMustBe6Digits,
              style: AppTextStyles.bodySmall.copyWith(
                color: context.appColors.error,
              ),
            ),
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
          AppLocalizations.of(context)!.newPassword,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _passwordController,
          hintText: AppLocalizations.of(context)!.newPasswordHint,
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
              return AppLocalizations.of(context)!.newPasswordRequired;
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
          AppLocalizations.of(context)!.confirmNewPassword,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _confirmPasswordController,
          hintText: AppLocalizations.of(context)!.confirmNewPasswordHint,
          focusNode: _confirmPasswordFocusNode,
          textInputAction: TextInputAction.done,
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
              return AppLocalizations.of(context)!.confirmNewPasswordRequired;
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

  Widget _buildSaveButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return CommonButton(
          height: 56.h,
          text: AppLocalizations.of(context)!.confirm,
          onPressed: state is AuthLoading ? null : _handleResetPassword,
          size: ButtonSize.large,
          type: ButtonType.primary,
          width: double.infinity,
          isLoading: state is AuthLoading,
        );
      },
    );
  }

  void _handleResetPassword() {
    // Validate OTP length
    String otpValue = _otpController.text.trim();
    if (otpValue.length != 6) {
      CustomToast.showError(
        context,
        AppLocalizations.of(context)!.pleaseEnterFullOtp,
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      // First verify OTP, then reset password
      context.read<AuthBloc>().add(
        AuthPasswordResetWithOtpRequested(
          email: widget.email,
          otpCode: otpValue,
          newPassword: _passwordController.text,
        ),
      );
    }
  }
}
