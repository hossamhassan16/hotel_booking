import 'package:dartz/dartz.dart';
import 'package:hotel_booking/core/errors/failures.dart';
import 'package:hotel_booking/core/usecases/usecase.dart';
import 'package:hotel_booking/features/profile/domain/entities/profile_entity.dart';
import 'package:hotel_booking/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUsecase implements UseCase<ProfileEntity, String> {
  final ProfileRepository repository;

  GetProfileUsecase(this.repository);

  @override
  Future<Either<Failure, ProfileEntity>> call(String userId) async {
    return await repository.getProfile(userId);
  }
}
