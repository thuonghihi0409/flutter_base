import 'dart:developer';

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
import '../bloc/auth_bloc.dart';

class PasswordRecoveryScreen extends StatefulWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}

class _PasswordRecoveryScreenState extends State<PasswordRecoveryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _captchaController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _captchaFocusNode = FocusNode();

  String? _captchaId;
  String? _captchaImageBase64;
  bool _isLoadingCaptcha = false;

  @override
  void initState() {
    super.initState();
    _loadCaptcha();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _captchaController.dispose();
    _emailFocusNode.dispose();
    _captchaFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadCaptcha() async {
    if (!mounted) return;

    setState(() {
      _isLoadingCaptcha = true;
    });

    try {
      final captchaData = await context.read<AuthBloc>().getCaptcha();
      if (mounted) {
        setState(() {
          _captchaId = captchaData['captchaId'];
          _captchaImageBase64 = captchaData['captchaCode'];
          _isLoadingCaptcha = false;
        });
      }
    } catch (e) {
      log(e.toString());
      if (mounted) {
        setState(() {
          _isLoadingCaptcha = false;
        });
        CustomToast.showError(
          context,
          '${AppLocalizations.of(context)!.cannotLoadCaptcha}: ${e.toString()}',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: CommonAppBar(
        title: AppLocalizations.of(context)!.forgotPasswordTitle,
      ),
      body: Container(
        decoration: BoxDecoration(color: colors.background),
        child: SafeArea(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthPasswordRecoverySuccess) {
                CustomToast.showSuccess(context, state.message);
                // Navigate directly to reset password screen (which now includes OTP)
                context.push(
                  '/reset-password?email=${_emailController.text.trim()}',
                );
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
                        children: [
                          SizedBox(height: 40.h),
                          Assets.images.svg.clock.svg(
                            height: 50.w,
                            width: 50.w,
                          ),

                          // App Logo
                          SizedBox(height: 40.h),

                          // Recovery Title

                          // Email Field
                          _buildEmailField(),

                          SizedBox(height: 30.h),

                          // Captcha Code Field (nhập mã)
                          _buildCaptchaCodeField(),

                          SizedBox(height: 40.h),

                          // Captcha Image (hiển thị hình)
                          _buildCaptchaImage(),

                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ),
                ),

                // Fixed bottom button
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
                  child: _buildContinueButton(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.emailLabel,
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
            _captchaFocusNode.requestFocus();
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
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return AppLocalizations.of(context)!.emailInvalidFormat;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return CommonButton(
          text: AppLocalizations.of(context)!.sendOtp,
          onPressed: state is AuthLoading ? null : _handlePasswordRecovery,
          size: ButtonSize.large,
          type: ButtonType.primary,
          width: double.infinity,
          isLoading: state is AuthLoading,
        );
      },
    );
  }

  Widget _buildCaptchaImage() {
    final colors = context.appColors;
    return Container(
      height: 60.h,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: colors.outline.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          // Captcha Image
          Expanded(
            child: _isLoadingCaptcha
                ? const Center(child: CircularProgressIndicator())
                : _captchaImageBase64 != null
                ? ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.r),
                      bottomLeft: Radius.circular(12.r),
                    ),
                    child: Image.memory(
                      Uri.parse(_captchaImageBase64!).data!.contentAsBytes(),
                      fit: BoxFit.cover,
                    ),
                  )
                : Center(
                    child: Text(
                      AppLocalizations.of(context)!.cannotLoadCaptcha,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: context.appColors.textSecondary,
                      ),
                    ),
                  ),
          ),
          // Refresh Button
          Container(
            width: 60.w,
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: context.appColors.outline.withOpacity(0.2),
                ),
              ),
            ),
            child: IconButton(
              onPressed: _loadCaptcha,
              icon: Icon(
                Icons.refresh,
                color: context.appColors.primary,
                size: 24.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaptchaCodeField() {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.captchaCode,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CommonTextField(
          controller: _captchaController,
          hintText: AppLocalizations.of(context)!.captchaCodeHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          focusNode: _captchaFocusNode,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return AppLocalizations.of(context)!.captchaCodeRequired;
            }
            return null;
          },
        ),
      ],
    );
  }

  void _handlePasswordRecovery() {
    if (_formKey.currentState!.validate()) {
      if (_captchaId == null) {
        CustomToast.showError(
          context,
          AppLocalizations.of(context)!.pleaseReloadCaptcha,
        );
        return;
      }

      context.read<AuthBloc>().add(
        AuthPasswordRecoveryRequested(
          email: _emailController.text.trim(),
          captchaCode: _captchaController.text.trim(),
          captchaId: _captchaId!,
        ),
      );
    }
  }
}
