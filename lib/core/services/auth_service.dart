import "package:supabase_flutter/supabase_flutter.dart";

class AuthService {
  static const String url = 'https://tcghjjrixgzilldelvri.supabase.co';

  static const String apiKey = 'sb_publishable_MzAqoqufxtE1upBmKNkkqA_JKAKTG1Q';
  static Future init() async {
    await Supabase.initialize(url: url, anonKey: apiKey);
  }


   // ✅ بتتحقق لو اليوزر مسجل دخول
  static bool isLoggedIn() {
    return Supabase.instance.client.auth.currentUser != null;
  }
}
  //   Future signIn({required String email,required String pass}) {

  //  Supabase obj = Supabase.instance;
  //  obj.

  //   }
  //   Future signUp({required String email,required String pass,required String name}){

  // }

