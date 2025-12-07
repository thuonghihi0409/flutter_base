import 'package:demo/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/common_widget.dart';
import '../../../../widgets/language_selector.dart';

import '../../data/models/auth_state.dart';
import '../bloc/auth_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: const CommonAppBar(
        title: '',
        actions: [ThemeToggleButton(), LanguageSelector()],
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: BoxDecoration(color: colors.background),
        child: SafeArea(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                // get profile
                CustomToast.showSuccess(
                  context,
                  AppLocalizations.of(context)!.loginSuccess,
                );
                context.go('/home');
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
                    SizedBox(height: 20.h),
                    Assets.images.png.lock.image(height: 100.w, width: 100.w),

                    // App Logo
                    //_buildLogo(),
                    SizedBox(height: 30.h),

                    // Login Title
                    _buildTitle(),
                    SizedBox(height: 30.h),

                    // Username Field
                    _buildUsernameField(),

                    SizedBox(height: 24.h),

                    // Password Field
                    _buildPasswordField(),

                    SizedBox(height: 16.h),

                    // Forgot Password
                    _buildForgotPassword(),

                    SizedBox(height: 20.h),

                    // Login Button
                    _buildLoginButton(),

                    SizedBox(height: 40.h),

                    // Register Link
                    _buildRegisterLink(),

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
      AppLocalizations.of(context)!.welcomeBack,
      style: AppTextStyles.headlineLarge.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.bold,
        fontSize: 32.sp,
      ),
    );
  }

  Widget _buildUsernameField() {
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
          controller: _usernameController,
          hintText: AppLocalizations.of(context)!.emailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          focusNode: _emailFocusNode,
          onSubmitted: (_) {
            _passwordFocusNode.requestFocus();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.person.svg(
              height: 20,
              width: 20,
              colorFilter: ColorFilter.mode(
                colors.textTertiary,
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
          AppLocalizations.of(context)!.passwordField,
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
          textInputAction: TextInputAction.done,
          onSubmitted: (_) {
            _handleLogin();
          },
          prefixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.svg.unlock.svg(height: 20, width: 20),
          ),
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: colors.textTertiary,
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
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildForgotPassword() {
    final colors = context.appColors;
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          context.push('/password-recovery');
        },
        child: Text(
          AppLocalizations.of(context)!.forgotPassword,
          style: AppTextStyles.labelLarge.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading =
            state is AuthLoading && state.type == AuthLoadingType.login;
        return CommonButton(
          text: AppLocalizations.of(context)!.loginButton,
          onPressed: isLoading ? null : _handleLogin,
          size: ButtonSize.large,
          type: ButtonType.primary,
          width: double.infinity,
          isLoading: isLoading,
        );
      },
    );
  }

  Widget _buildRegisterLink() {
    final colors = context.appColors;
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: AppLocalizations.of(context)!.dontHaveAccount,
            style: AppTextStyles.bodyLarge.copyWith(
              color: colors.textSecondary,
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: () {
                context.push('/register');
              },
              child: Text(
                AppLocalizations.of(context)!.register,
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

  void _handleLogin() {
    // if (_formKey.currentState!.validate()) {
    //   final loginRequest = LoginRequest(
    //     username: _usernameController.text.trim(),
    //     password: _passwordController.text,
    //     rememberMe: _rememberMe,
    //   );

    //   // context.read<AuthBloc>().add(
    //   //   AuthLoginRequested(loginRequest: loginRequest),
    //   // );
    //
    // }
    context.go('/home');
  }
}
