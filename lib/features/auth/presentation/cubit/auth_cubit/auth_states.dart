class AuthStates {}

class AuthInitialState extends AuthStates {}

class AuthLoadingState extends AuthStates {}

class AuthLoadedLoginState extends AuthStates {}

class AuthFailureLoginState extends AuthStates {
  String errMsg;
  AuthFailureLoginState({required this.errMsg});
}

class AuthLoadedSignUpState extends AuthStates {}

class AuthFailureSignUpState extends AuthStates {
  String errMsg;
  AuthFailureSignUpState(this.errMsg);
}
