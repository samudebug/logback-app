import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:logback_app/data/services/auth/auth_service.dart';

class AuthServiceFirebase implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Future<void> signUp({required String email, required String password}) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
    
      
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw Exception("Password too weak!");
      } else if (e.code == 'email-already-in-use') {
        throw Exception("Email already in use");
      }
    } catch (e) {
      log("Error $e", error: e);
      rethrow;
    }

  }
  
  @override
  Future<String> getAuthToken() async {
    if (_auth.currentUser == null) throw Exception("No user logged in!");
    final token = await _auth.currentUser!.getIdToken();
    if (token == null) throw Exception("No auth token!");
    return token;

  }
}