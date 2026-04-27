import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Get Current user
  User? get currentUser => _firebaseAuth.currentUser;

  // isUser LoggedIn
  bool get isLoggedIn => currentUser != null;



  /// SignIn with email and password
  Future<UserCredential> signIn(
      {required String email, required String password}) async {
    try {
      return await _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Signout
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Forgot/Reset Passeord
  Future <void> forgotPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }


  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case "weak-password":
        return "The Provided password is too weak.";
      case "email-already-in-use":
        return "The account already exist for an email.";
      case "invalid-email":
        return "The email address is badly formatted.";
      case "user-not-found":
        return "NO user found for that email.";
      case "wrong-password":
        return "Wrong Password provided for that user.";
      case "user-disabled":
        return "The user account has been disabled by an administrator.";
      default:
        return "Something went wrong, Please try again later.";
    }
  }
}


