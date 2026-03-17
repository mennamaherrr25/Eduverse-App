import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/auth_cubit/auth_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthRepo authRepo;
  AuthCubit(this.authRepo) : super(AuthInitialState());

  Future<void> getSignIn({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    final res = await authRepo.signIn(email: email, password: password);

    res.fold(
      (e) => emit(AuthFailureLoginState(errMsg: e.toString())),
      (success) => emit(AuthLoadedLoginState()),
    );
  }

  Future<void> getSignUp({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(AuthLoadingState());
    final res = await authRepo.signUp(
      email: email,
      password: password,
      name: name,
    );
    res.fold(
      (error) => emit(AuthFailureSignUpState(error.toString())),
      (success) => emit(AuthLoadedSignUpState()),
    );
  }
}
