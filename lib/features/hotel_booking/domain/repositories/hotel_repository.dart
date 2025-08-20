import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/hotel_entity.dart';
import '../entities/booking_entity.dart';
import '../entities/hotel_stats_entity.dart';

abstract class HotelRepository {
  Future<Either<Failure, List<HotelEntity>>> getOwnerHotels(String ownerId);
  Future<Either<Failure, HotelStatsEntity>> getOwnerStats(String ownerId);
  Future<Either<Failure, List<BookingEntity>>> getHotelBookings(String hotelId, {int? limit});
  Future<Either<Failure, void>> addHotel(HotelEntity hotel);
  Future<Either<Failure, void>> updateHotel(HotelEntity hotel);
  Future<Either<Failure, void>> deleteHotel(String hotelId);
}
