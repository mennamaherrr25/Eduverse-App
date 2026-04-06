import 'package:e_learning_app/features/profile/presentation/cubit/profile_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit() : super(InitialProfileState());
  String currentId = Supabase.instance.client.auth.currentUser!.id;
  void getProfileData() async {
    emit(LoadingProfileState());
    try {
      await Future.delayed(
        Duration(milliseconds: 300),
      ); // ✅ عشان يظهر الـ indicator
      final name =
          Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ??
          'User';

      final email = Supabase.instance.client.auth.currentUser?.email ?? '';
      emit(LoadedProfileState(name: name, email: email));
    } catch (e) {
      emit(FailureProfileState(errMsg: e.toString()));
    }
  }
}
// Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ??       'User';