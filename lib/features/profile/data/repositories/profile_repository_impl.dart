import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';
import 'package:hotel_booking/features/profile/domain/repositories/profile_repository.dart';
import 'package:hotel_booking/features/profile/data/models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseFirestore firestore;
  final FirebaseStorage storage;

  ProfileRepositoryImpl({
    required this.firestore,
    required this.storage,
  });

  @override
  Future<Either<Failure, ProfileEntity>> getProfile(String userId) async {
    try {
      final doc = await firestore.collection('profiles').doc(userId).get();

      if (doc.exists) {
        final profileModel = ProfileModel.fromMap(doc.data()!);
        return Right(profileModel.toEntity());
      } else {
        // Create default profile if doesn't exist
        final defaultProfile = ProfileEntity(
          id: userId,
          email: '',
          name: null,
          phone: null,
          address: null,
          role: 'user',
          isEmailVerified: false,
          createdAt: DateTime.now(),
          lastUpdated: DateTime.now(),
        );

        final profileModel = ProfileModel.fromEntity(defaultProfile);
        await firestore
            .collection('profiles')
            .doc(userId)
            .set(profileModel.toMap());
        return Right(defaultProfile);
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile(ProfileEntity profile) async {
    try {
      final profileModel = ProfileModel.fromEntity(profile);
      await firestore.collection('profiles').doc(profile.id).set(
            profileModel.toMap(),
            SetOptions(merge: true),
          );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadProfileImage(
      String userId, String imagePath) async {
    try {
      // TODO: Implement image upload to Firebase Storage
      // For now, return a placeholder URL
      return const Right('https://via.placeholder.com/150');
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount(String userId) async {
    try {
      await firestore.collection('profiles').doc(userId).delete();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
