import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepo {
  String currentId = Supabase.instance.client.auth.currentUser!.id;
  List<CourseModel> courseList = [];
  Future<Either<String, List<CourseModel>>> getData() async {
    try {
      final res = await Supabase.instance.client.from('courses').select();
      courseList = [];
      for (var course in res) {
        courseList.add(CourseModel.fromjson(course));
      }

      return right(courseList);
    } catch (e) {
      return left(e.toString());
    }
  }

  ////////////////1//////////////
  Future<Either<String, Map<String, dynamic>>> getUserName() async {
    try {
      final res = await Supabase.instance.client
          .from('users')
          .select('name')
          .eq('id', currentId)
          .single();
      return right(res);
    } catch (e) {
      return left(e.toString());
    }
  }
}
//بس فاكر إنك ممكن تجيب الاسم أسرع من الـ auth مباشرة من غير call للداتابيز:
//Supabase.instance.client.auth.currentUser?.userMetadata?['name'];