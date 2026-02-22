import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static FirebaseAuth auth = FirebaseAuth.instance;

  static void signInWithEmailAndPassword(String email, String password) async {
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> signOut() async {
    return await auth.signOut();
  }
}
