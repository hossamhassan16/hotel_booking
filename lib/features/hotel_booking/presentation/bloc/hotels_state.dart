import 'package:equatable/equatable.dart';
import '../../domain/entities/hotel_entity.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/hotel_stats_entity.dart';

abstract class HotelsState extends Equatable {
  const HotelsState();

  @override
  List<Object> get props => [];
}

class HotelsInitial extends HotelsState {}

class HotelsLoading extends HotelsState {}

class HotelsLoaded extends HotelsState {
  final List<HotelEntity> hotels;
  final HotelStatsEntity? stats;
  final Map<String, List<BookingEntity>> hotelBookings;
  final String selectedFilter;

  const HotelsLoaded({
    required this.hotels,
    this.stats,
    required this.hotelBookings,
    required this.selectedFilter,
  });

  @override
  List<Object> get props => [hotels, stats ?? '', hotelBookings, selectedFilter];

  HotelsLoaded copyWith({
    List<HotelEntity>? hotels,
    HotelStatsEntity? stats,
    Map<String, List<BookingEntity>>? hotelBookings,
    String? selectedFilter,
  }) {
    return HotelsLoaded(
      hotels: hotels ?? this.hotels,
      stats: stats ?? this.stats,
      hotelBookings: hotelBookings ?? this.hotelBookings,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }

  List<HotelEntity> get filteredHotels {
    if (selectedFilter == 'All') return hotels;
    // Add filtering logic based on booking status if needed
    return hotels;
  }
}

class HotelsError extends HotelsState {
  final String message;

  const HotelsError(this.message);

  @override
  List<Object> get props => [message];
}
