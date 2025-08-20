import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hotel_entity.dart';
import '../repositories/hotel_repository.dart';

class GetOwnerHotels implements UseCase<List<HotelEntity>, String> {
  final HotelRepository repository;

  GetOwnerHotels(this.repository);

  @override
  Future<Either<Failure, List<HotelEntity>>> call(String ownerId) async {
    return await repository.getOwnerHotels(ownerId);
  }
}
