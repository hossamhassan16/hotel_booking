import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/core/usecases/usecase.dart';
import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';
import 'package:hotel_booking/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileUsecase implements UseCase<void, ProfileEntity> {
  final ProfileRepository repository;

  UpdateProfileUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(ProfileEntity profile) async {
    return await repository.updateProfile(profile);
  }
}
