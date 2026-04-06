import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/features/auth/presentation/views/login_view.dart';
import 'package:e_learning_app/features/auth/presentation/views/signup_view.dart';
import 'package:e_learning_app/features/course_details/presentation/views/course_details_view.dart';
import 'package:e_learning_app/features/course_videos/data/models/video_model.dart';
import 'package:e_learning_app/features/course_videos/presentation/views/course_videos_view.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/home/presentation/views/home_view.dart';
import 'package:e_learning_app/features/layout/presentation/views/layout_bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (context) => LoginView());
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (context) => SignupView());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (context) => HomeView());

      case AppRoutes.layout:
        return MaterialPageRoute(builder: (context) => LayoutView());
      case AppRoutes.courseDetails:
        ///////
        final courseModel = setting.arguments as CourseModel;
        return MaterialPageRoute(
          builder: (context) => CourseDetailsView(courseModel: courseModel),
        );
      // case AppRoutes.courseVideos:
       
      //   return MaterialPageRoute(
      //     builder: (context) => CourseVideosView(),
      //   );

      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Text('No route is defined for ${setting.name}'),
            ),
          ),
        );
    }
  }
}
