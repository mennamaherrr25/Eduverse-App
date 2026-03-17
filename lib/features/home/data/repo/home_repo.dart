import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepo {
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
Future getUserName()async{

 await Supabase.instance.client.from('users').select('name');
}

}
