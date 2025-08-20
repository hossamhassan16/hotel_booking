import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) async {
      if (event is LoginEvent) {
        emit(LoginLoading());
        try {
          UserCredential userCredential =
              await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: event.email,
            password: event.password,
          );

          final uid = userCredential.user!.uid;
          // First try to get from 'users'
          DocumentSnapshot doc = await FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .get();

          String? role;

          if (doc.exists && doc.data() != null && doc['role'] != null) {
            role = doc['role'];
          } else {
            // If not found in users, try owners
            doc = await FirebaseFirestore.instance
                .collection('owners')
                .doc(uid)
                .get();

            if (doc.exists && doc.data() != null && doc['role'] != null) {
              role = doc['role'];
            }
          }

          if (role != null) {
            emit(LoginSuccess(role: role));
          } else {
            emit(LoginFailure(
                errMessage: "Role not assigned. Please contact support."));
          }
        } on FirebaseAuthException catch (e) {
          if (e.code == 'user-not-found') {
            emit(LoginFailure(errMessage: "User not found"));
          } else if (e.code == 'wrong-password') {
            emit(LoginFailure(errMessage: "Wrong password"));
          } else {
            emit(LoginFailure(errMessage: "Something went wrong"));
          }
        } catch (e) {
          emit(LoginFailure(errMessage: "Something went wrong"));
        }
      } else if (event is RegisterEvent) {
        emit(RegisterLoading());
        try {
          UserCredential userCredential =
              await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: event.email,
            password: event.password,
          );

          final String targetCollection =
              event.role == "Owner" ? "owners" : "users";

          await FirebaseFirestore.instance
              .collection(targetCollection)
              .doc(userCredential.user!.uid)
              .set({
            'email': event.email,
            'role': event.role,
            'createdAt': FieldValue.serverTimestamp(),
          });

          emit(RegisterSuccess());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'weak-password') {
            emit(RegisterFailure(errMessage: "Weak password"));
          } else if (e.code == 'email-already-in-use') {
            emit(RegisterFailure(errMessage: "E-mail already in use"));
          } else {
            emit(RegisterFailure(errMessage: "There was an error"));
          }
        } catch (e) {
          emit(RegisterFailure(errMessage: "There was an error"));
        }
      }
    });
  }
}
