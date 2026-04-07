import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/constants/app_icons.dart';
import 'package:e_learning_app/core/function.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/core/utils/app_validation.dart';
import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_horizontal_divider.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_icon.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/top_logo.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: BlocProvider(
        // create: (context) => AuthCubit(AuthRepo()),
        create: (context) => AuthCubit(context.read<AuthRepo>()),

        child: BlocConsumer<AuthCubit, AuthStates>(
          listener: (context, state) {
            if (state is AuthLoadedLoginState) {
              SnackBarMessage(text: 'Login success', context: context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.layout,
                (roure) => false,
              );
            }
            // if (state is AuthFailureLoginState) {
            //   SnackBarMessage(text: state.errMsg.toString(), context: context);
            // }
            if (state is AuthFailureLoginState) {
              SnackBarMessage(
                text: 'This email is not registered. Please sign up first.',
                context: context,
                backgroundColor: Colors.red,
              );
              // ✅ بيظهر رسالة واضحة للـ user
              // ScaffoldMessenger.of(context).showSnackBar(
              //   SnackBar(
              //     content: Text(
              //       'This email is not registered. Please sign up first.',
              //     ),
              //     backgroundColor: Colors.red,
              //    // behavior: SnackBarBehavior.floating,
              //   ),
              // );
            }
          },
          builder: (context, state) {
            ////////////
            bool isLoading = state is AuthLoadingState;
            return ModalProgressHUD(
              inAsyncCall: isLoading,
              child: Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      TopLogo(title: 'EduVerse', subTitle: 'Login'),
                      LoginViewBody(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 42, bottom: 8),
              child: CustomTextWidget(
                text: 'Email',
                style: AppTextStyles.s14w600(),
              ),
            ),
            CustomTextFormField(
              controller: emailController,
              hintText: 'Enter your email',
              prefixIcon: Icon(
                Icons.email_outlined,
                color: AppColors.primaryColor.withValues(alpha: .6),
              ),
              validator: AppValidation.validateEmail,
            ),

            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 8),
              child: CustomTextWidget(
                text: 'Password',
                style: AppTextStyles.s14w600(),
              ),
            ),
            CustomTextFormField(
              isPassword: true,
              controller: passwordController,
              hintText: 'Enter your password',
              prefixIcon: Icon(
                Icons.lock_outlined,
                color: AppColors.primaryColor.withValues(alpha: .6),
              ),
              suffixIcon: Icon(
                Icons.visibility_outlined,
                color: Color(0xff6B7280),
              ),
              validator: (value) => AppValidation.validatePassword(value),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 34),
              child: Align(
                alignment: Alignment.centerRight,
                child: CustomTextWidget(
                  text: 'Forgot Password?',
                  style: AppTextStyles.s16w400gr(),
                ),
              ),
            ),
            CustomButton(
              text: 'Login',
              style: AppTextStyles.s14w600().copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  context.read<AuthCubit>().getSignIn(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30, bottom: 34),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomHorizontalDivider(endindent: 10),
                  CustomTextWidget(
                    text: 'or continue with',
                    style: AppTextStyles.s16w400gr().copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  CustomHorizontalDivider(indent: 10),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomIcon(icon: AppIcons.googleIcon),
                CustomIcon(icon: AppIcons.facebookIcon),
                CustomIcon(icon: AppIcons.appleIcon),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 71, bottom: 45),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextWidget(
                    text: "Don't have an account?",
                    style: AppTextStyles.s16w400gr(),
                  ),

                  CustomTextButton(
                    text: 'Sign Up',
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.signup);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
