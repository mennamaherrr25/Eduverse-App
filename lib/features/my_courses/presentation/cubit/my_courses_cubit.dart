import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/my_courses/data/repo/my_courses_repo.dart';
import 'package:e_learning_app/features/my_courses/presentation/cubit/my_courses_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCoursesCubit extends Cubit<MyCoursesStates> {
  MyCoursesCubit(this.myCoursesRepo) : super(InitialMyCoursesStates());

  MyCoursesRepo myCoursesRepo;
  Future<void> getCoursesList() async {
    emit(LoadingMyCoursesStates());
    final res = await myCoursesRepo.getMyCourses();
    res.fold(
      (error) {
        emit(FailureMyCoursesStates(errMsg: error.toString()));
      },
      (courses) {
        emit(LoadedMyCoursesStates(coursesList: courses));
      },
    );
  }
}
