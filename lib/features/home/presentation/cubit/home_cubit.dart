import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/presentation/cubit/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  final HomeRepo homeRepo;
  HomeCubit(this.homeRepo) : super(InitialHomeState());
  String userName = ''; // ✅ متغير بيخزن الاسم

  Future<void> getCourseData() async {
    emit(LoadingHomeState());
    /////////////////////4////////////
    await getUserName();
    final res = await homeRepo.getData();

    res.fold(
      (error) => emit(FailureHomeState(error.toString())),
      (courses) => emit(LoadedHomeState(courseList: courses)),
    );
  }

  ///////////////////3//////////////
  Future<void> getUserName() async {
    final res = await homeRepo.getUserName();
    res.fold(
      (error) => emit(FailureHomeState(error.toString())),
      (data) => userName = data['name']
    );
  }
}
