import 'package:firebase_auth/firebase_auth.dart';
import 'package:deez_nuts_build_1/myuser.dart';
import 'package:rxdart/rxdart.dart';

// auth class for handling authentication, bar the registration side that was already done in screen 3

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // create a myuser object based on User (ie old FirebaseUser)
  MyUser? _myUserFromUser(User? user) {
    return user != null ? MyUser(uid: user.uid) : null;
  }

// auth change user stream
  Stream<MyUser?> get theUser {
    return _auth
        .authStateChanges()
        .debounceTime(Duration(milliseconds: 100)) // Prevent flickering
        .map((User? user) => _myUserFromUser(user));
  }

// sign in with email and password
  Future signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user; // Handle nullable User
      if (user != null) {
        return _myUserFromUser(user);
      } else {
        print('Error: No user returned from Firebase.');
        return null;
      }
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  // sign in anon method.
  Future<MyUser?> signInAnon() async {
    try {
      print('Starting anonymous sign-in...');
      UserCredential result = await _auth.signInAnonymously();
      print('Logged in');
      return _myUserFromUser(result.user);
    } catch (e) {
      print('Error during sign-in: $e');
      return null; // No fallback to `currentUser`
    }
  }

// log out method
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      print('User has been signed out successfully.');
    } catch (e) {
      print('Error during sign-out: $e');
    }
  }
}
