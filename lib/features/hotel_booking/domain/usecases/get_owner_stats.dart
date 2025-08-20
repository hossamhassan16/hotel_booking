import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/hotel_stats_entity.dart';
import '../repositories/hotel_repository.dart';

class GetOwnerStats implements UseCase<HotelStatsEntity, String> {
  final HotelRepository repository;

  GetOwnerStats(this.repository);

  @override
  Future<Either<Failure, HotelStatsEntity>> call(String ownerId) async {
    return await repository.getOwnerStats(ownerId);
  }
}
