import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepo {
  SupabaseClient supabase = Supabase.instance.client;
  Future<Either<String, void>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await supabase.auth.signInWithPassword(email: email, password: password);

      return right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      await supabase.auth.signUp(
        email: email,
        password: password,
        //////////////
        data: {"name": name},
      );
      ////////بعد ما عملت ساين اب  حفظلي الايميل وال والاسم في ال user table
      await saveUserData(name: name, email: email);
      return right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
// حفظت الداتا في جدول اليوزرز اللي عملته دي حاجه زيادة عن ال اوث دي مفيدة في حالة لو عايزه اخرن
//داتا تانيه ال اوث مش بيوفرها زي الافاتار مثلا 
  Future<Either<String, void>> saveUserData({
    required String name,
    required String email,
  }) async {
    try {
      await supabase.from('users').insert({
        "id": supabase.auth.currentUser!.id,
        "name": name,
        "email": email,
      });
      return right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
