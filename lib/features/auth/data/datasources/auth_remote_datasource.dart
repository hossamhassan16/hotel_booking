import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<void> register({required String email, required String password, required String role});
  Future<void> resetPassword({required String email});
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl(this._firebaseAuth, this._firestore);

  @override
  Future<UserModel> login({required String email, required String password}) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      
      // First try to get from 'users'
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(uid)
          .get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromFirestore(doc);
      }

      // If not found in users, try owners
      doc = await _firestore
          .collection(AppConstants.ownersCollection)
          .doc(uid)
          .get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromFirestore(doc);
      }

      throw const AuthException("Role not assigned. Please contact support.");
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw const AuthException("User not found");
        case 'wrong-password':
          throw const AuthException("Wrong password");
        default:
          throw const AuthException("Authentication failed");
      }
    } catch (e) {
      if (e is AuthException) rethrow;
      throw const AuthException("Something went wrong");
    }
  }

  @override
  Future<void> register({required String email, required String password, required String role}) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final targetCollection = role == AppConstants.ownerRole 
          ? AppConstants.ownersCollection 
          : AppConstants.usersCollection;

      final userModel = UserModel(
        id: userCredential.user!.uid,
        email: email,
        role: role,
        createdAt: DateTime.now(),
      );

      await _firestore
          .collection(targetCollection)
          .doc(userCredential.user!.uid)
          .set(userModel.toFirestore());
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'weak-password':
          throw const AuthException("Weak password");
        case 'email-already-in-use':
          throw const AuthException("E-mail already in use");
        default:
          throw const AuthException("Registration failed");
      }
    } catch (e) {
      if (e is AuthException) rethrow;
      throw const AuthException("Registration failed");
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw const AuthException("User not found");
        default:
          throw const AuthException("Failed to send reset email");
      }
    } catch (e) {
      throw const AuthException("Failed to send reset email");
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw const AuthException("Failed to logout");
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) return null;

      // Try to get from users collection first
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(user.uid)
          .get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromFirestore(doc);
      }

      // Try owners collection
      doc = await _firestore
          .collection(AppConstants.ownersCollection)
          .doc(user.uid)
          .get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromFirestore(doc);
      }

      return null;
    } catch (e) {
      throw const AuthException("Failed to get current user");
    }
  }
}
