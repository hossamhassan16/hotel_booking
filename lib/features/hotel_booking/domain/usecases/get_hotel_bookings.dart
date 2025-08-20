import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking_entity.dart';
import '../repositories/hotel_repository.dart';

class GetHotelBookingsParams {
  final String hotelId;
  final int? limit;

  GetHotelBookingsParams({required this.hotelId, this.limit});
}

class GetHotelBookings implements UseCase<List<BookingEntity>, GetHotelBookingsParams> {
  final HotelRepository repository;

  GetHotelBookings(this.repository);

  @override
  Future<Either<Failure, List<BookingEntity>>> call(GetHotelBookingsParams params) async {
    return await repository.getHotelBookings(params.hotelId, limit: params.limit);
  }
}
