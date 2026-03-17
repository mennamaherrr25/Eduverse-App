import 'package:e_learning_app/core/function.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/sign_up_view_body.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/top_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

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
            if (state is AuthLoadedSignUpState) {
              SnackBarMessage(text: 'SignUp success', context: context);
              Navigator.pushReplacementNamed(context, AppRoutes.layout);
            }
            if (state is AuthFailureSignUpState) {
              SnackBarMessage(text: state.errMsg.toString(), context: context);
            }
          },
          builder: (context, state) {
            bool isLoading = state is AuthLoadingState;

            return ModalProgressHUD(
              inAsyncCall: isLoading,
              child: Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      TopLogo(title: 'EduVerse', subTitle: 'Sign Up'),
                      SignUpViewBody(),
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
