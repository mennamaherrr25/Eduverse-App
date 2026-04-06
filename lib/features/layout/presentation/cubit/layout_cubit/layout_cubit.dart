import 'package:e_learning_app/features/auth/presentation/views/login_view.dart';
import 'package:e_learning_app/features/auth/presentation/views/signup_view.dart';
import 'package:e_learning_app/features/home/presentation/views/home_view.dart';
import 'package:e_learning_app/features/layout/presentation/cubit/layout_cubit/layout_states.dart';
import 'package:e_learning_app/features/my_courses/presentation/views/my_courses_view.dart';
import 'package:e_learning_app/features/profile/presentation/views/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutCubit extends Cubit<LayoutStates> {
  LayoutCubit() : super(InitialLayoutStates());

  int currentIndex = 0;
  List<Widget> views = [HomeView(), MyCoursesView(), ProfileView()];

  void changeLayoutNavBarState(int index) {
    currentIndex = index;

    emit(LayoutChangeState());
  }
}
