import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseDetailsRepo {
  Future<Either<String, void>> enrollCourse({
    required String userId,
    required String courseId,
  }) async {
    try {
      await Supabase.instance.client.from('enrollments').insert({
        'user_id': userId,
        'course_id': courseId,
      });
      return right(null);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  // 👇 ميثود جديدة لفحص إذا المستخدم مسجل بالفعل
  Future<Either<String, bool>> checkEnrollment({
    required String userId,
    required String courseId,
  }) async {
    try {
      final response = await Supabase.instance.client
          .from('enrollments')
          .select()
          .eq('course_id', courseId)
          .eq('user_id', userId)
          .maybeSingle();
      return right(response != null);
    } catch (e) {
      return left(e.toString());
    }
  }
}
