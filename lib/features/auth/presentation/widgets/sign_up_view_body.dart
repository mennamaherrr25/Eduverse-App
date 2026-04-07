import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/constants/app_icons.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/core/utils/app_validation.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_horizontal_divider.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_icon.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  void dispose() {
    nameController.dispose();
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
            SignUpFields(
              nameController: nameController,
              emailController: emailController,
              passwordController: passwordController,
            ),
            SignUpButton(
              formKey: formKey,
              emailController: emailController,
              passwordController: passwordController,
              nameController: nameController,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30, bottom: 34),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomHorizontalDivider(endindent: 10),
                  CustomTextWidget(
                    text: 'or sign up with',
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
                    text: "Already have an account?",
                    style: AppTextStyles.s16w400gr(),
                  ),

                  CustomTextButton(
                    text: 'Sign In',
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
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

class SignUpButton extends StatelessWidget {
  const SignUpButton({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 34),
      child: CustomButton(
        text: 'Sign Up',
        style: AppTextStyles.s14w600().copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        onPressed: () {
          if (formKey.currentState!.validate()) {
            context.read<AuthCubit>().getSignUp(
              email: emailController.text,
              password: passwordController.text,
              name: nameController.text,
            );
          }
        },
      ),
    );
  }
}

class SignUpFields extends StatelessWidget {
  const SignUpFields({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
  });
  final TextEditingController? nameController;
  final TextEditingController? emailController;
  final TextEditingController? passwordController;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 42, bottom: 8),
          child: CustomTextWidget(
            text: 'Full name',
            style: AppTextStyles.s14w600(),
          ),
        ),
        CustomTextFormField(
          controller: nameController,
          hintText: 'Enter your Full name',
          prefixIcon: Icon(
            Icons.person_outline,
            color: AppColors.primaryColor.withValues(alpha: .6),
          ),
          validator: AppValidation.validateText,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 8),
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
          suffixIcon: Icon(Icons.visibility_outlined, color: Color(0xff6B7280)),
          validator: AppValidation.validatePassword,
        ),
      ],
    );
  }
}
