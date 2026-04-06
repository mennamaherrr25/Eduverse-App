class ProfileStates {}

class InitialProfileState extends ProfileStates {}

class LoadingProfileState extends ProfileStates {}

class LoadedProfileState extends ProfileStates {
  final String name;
  final String email;
  LoadedProfileState({required this.name, required this.email});
}

class FailureProfileState extends ProfileStates {
  final String errMsg;
  FailureProfileState({required this.errMsg});
}
