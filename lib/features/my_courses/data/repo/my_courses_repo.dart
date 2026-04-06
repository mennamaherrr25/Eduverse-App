import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyCoursesRepo {
  List<CourseModel> coursesList = [];
  static final userId = sup.auth.currentUser!.id;
  static final sup = Supabase.instance.client;

  Future<Either<String, List<CourseModel>>> getMyCourses() async {
    try {
      final res = await sup
          .from('enrollments')
          .select('courses(*)')
          .eq('user_id', userId);

      coursesList = [];

      for (var course in res) {
        coursesList.add(CourseModel.fromjson(course['courses']));
      }

      return right(coursesList);
    } catch (e) {
      return left(e.toString());
    }
  }
}
// [
//{
//courses: {
//id: c023e457-8375-4f8f-a079-d3c75e7d2ee9, 
//desc: Learn Android App Development in both Java &Kotlin Languages. You'll master Android fromZERO to HERO.    modiyy it so i can wrap it with a text widget, 
//image: https://miro.medium.com/v2/resize:fit:828/format:webp/1*cWklGlA01JspimzBenSUKA.jpeg,
// price: 1150,
// title: Flutter Course,
// created_at: 2026-03-14T13:35:08.975887+00:00
//}
///}
////]