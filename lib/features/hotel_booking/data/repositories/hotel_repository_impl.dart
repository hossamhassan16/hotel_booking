import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/hotel_entity.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/hotel_stats_entity.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../datasources/hotel_remote_data_source.dart';
import '../models/hotel_model.dart';

class HotelRepositoryImpl implements HotelRepository {
  final HotelRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  HotelRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<HotelEntity>>> getOwnerHotels(String ownerId) async {
    if (await networkInfo.isConnected) {
      try {
        final hotels = await remoteDataSource.getOwnerHotels(ownerId);
        return Right(hotels);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, HotelStatsEntity>> getOwnerStats(String ownerId) async {
    if (await networkInfo.isConnected) {
      try {
        final hotels = await remoteDataSource.getOwnerHotels(ownerId);
        
        // Calculate stats from hotels and their bookings
        int totalBookings = 0;
        double totalRevenue = 0.0;
        
        for (final hotel in hotels) {
          final bookings = await remoteDataSource.getHotelBookings(hotel.id);
          totalBookings += bookings.length;
          totalRevenue += bookings.fold(0.0, (sum, booking) => sum + booking.totalPrice);
        }

        final stats = HotelStatsEntity(
          totalHotels: hotels.length,
          totalBookings: totalBookings,
          totalRevenue: totalRevenue,
        );

        return Right(stats);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, List<BookingEntity>>> getHotelBookings(String hotelId, {int? limit}) async {
    if (await networkInfo.isConnected) {
      try {
        final bookings = await remoteDataSource.getHotelBookings(hotelId, limit: limit);
        return Right(bookings);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> addHotel(HotelEntity hotel) async {
    if (await networkInfo.isConnected) {
      try {
        final hotelModel = HotelModel.fromEntity(hotel);
        await remoteDataSource.addHotel(hotelModel, hotel.id); // Using id as ownerId for now
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> updateHotel(HotelEntity hotel) async {
    if (await networkInfo.isConnected) {
      try {
        final hotelModel = HotelModel.fromEntity(hotel);
        await remoteDataSource.updateHotel(hotelModel);
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteHotel(String hotelId) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteHotel(hotelId);
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure('Failed to fetch owner hotels'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }
}
