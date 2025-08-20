import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile(String userId);
  Future<Either<Failure, void>> updateProfile(ProfileEntity profile);
  Future<Either<Failure, String>> uploadProfileImage(String userId, String imagePath);
  Future<Either<Failure, void>> deleteAccount(String userId);
}
