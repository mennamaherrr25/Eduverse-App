import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/app_text_styles.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_button.dart';
import 'package:e_learning_app/features/auth/presentation/widgets/custom_text_widgets.dart';
import 'package:e_learning_app/features/home/presentation/widgets/custom_course_card.dart';
import 'package:e_learning_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:e_learning_app/features/profile/presentation/cubit/profile_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..getProfileData(),
      child: ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: AppColors.primaryColor,
            title: CustomTextWidget(
              text: 'My profile',
              style: AppTextStyles.s20bold(),
            ),
          ),
          body: BlocBuilder<ProfileCubit, ProfileStates>(
            builder: (context, state) {
              if (state is LoadingProfileState) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor, // ✅ indicator هنا
                  ),
                );
              }

              if (state is LoadedProfileState) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomTextWidget(
                                text: 'Name',
                                style: AppTextStyles.s16w400gr().copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              CustomTextWidget(
                                text: state.name,
                                style: AppTextStyles.s18w500().copyWith(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: CustomTextWidget(
                                  text: 'Email',
                                  style: AppTextStyles.s16w400gr().copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              CustomTextWidget(
                                text: state.email,
                                style: AppTextStyles.s18w500().copyWith(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                          ),
                          onPressed: () async {
                            setState(
                              () => isLoading = true,
                            ); //  شغل الـ loading
                            await Supabase.instance.client.auth.signOut();
                            setState(
                              () => isLoading = false,
                            ); //  وقف الـ loading
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.login,
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.logout_sharp,
                                color: Colors.white,
                                size: 24,
                              ),
                              CustomTextWidget(
                                text: ' Logout ',
                                style: AppTextStyles.s14w600().copyWith(
                                  color: Colors.white,

                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
