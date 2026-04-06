import 'package:e_learning_app/core/routing/app_router.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/services/auth_service.dart';
import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/views/login_view.dart';
import 'package:e_learning_app/features/course_videos/data/repo/videos_Repo.dart';
import 'package:e_learning_app/features/course_videos/presentation/cubit/course_videos_cubit.dart';
import 'package:e_learning_app/features/layout/presentation/views/layout_bottom_nav_bar.dart';

// أضفنا import للـ AuthRepo لأننا سنستخدمه في RepositoryProvider

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// أضفنا flutter_bloc لاستخدام RepositoryProvider

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthService.init();
  runApp(const ElearningAppp());
}

class ElearningAppp extends StatelessWidget {
  const ElearningAppp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepo(),

      // أنشأنا AuthRepo مرة واحدة في أعلى التطبيق
      // حتى يمكن لأي Cubit استخدامه بدون إنشاء instance جديد
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E_learning Appp',
        theme: ThemeData(fontFamily: 'NimbusSanL'),

        home: AuthService.isLoggedIn() ? LayoutView() : LoginView(),
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
