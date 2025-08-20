import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/usecases/get_owner_hotels.dart';
import '../../domain/usecases/get_owner_stats.dart';
import '../../domain/usecases/get_hotel_bookings.dart';
import 'hotels_event.dart';
import 'hotels_state.dart';

class HotelsBloc extends Bloc<HotelsEvent, HotelsState> {
  final GetOwnerHotels getOwnerHotels;
  final GetOwnerStats getOwnerStats;
  final GetHotelBookings getHotelBookings;

  HotelsBloc({
    required this.getOwnerHotels,
    required this.getOwnerStats,
    required this.getHotelBookings,
  }) : super(HotelsInitial()) {
    on<LoadOwnerHotels>(_onLoadOwnerHotels);
    on<LoadOwnerStats>(_onLoadOwnerStats);
    on<LoadHotelBookings>(_onLoadHotelBookings);
    on<FilterHotelsChanged>(_onFilterHotelsChanged);
  }

  Future<void> _onLoadOwnerHotels(
    LoadOwnerHotels event,
    Emitter<HotelsState> emit,
  ) async {
    emit(HotelsLoading());

    final result = await getOwnerHotels(event.ownerId);

    await result.fold(
      (failure) async => emit(const HotelsError('Failed to load hotels')),
      (hotels) async {
        // Load stats and bookings for each hotel
        final statsResult = await getOwnerStats(event.ownerId);
        final hotelBookings = <String, List<BookingEntity>>{};

        for (final hotel in hotels) {
          final bookingsResult = await getHotelBookings(
            GetHotelBookingsParams(hotelId: hotel.id, limit: 3),
          );
          bookingsResult.fold(
            (failure) => hotelBookings[hotel.id] = [],
            (bookings) => hotelBookings[hotel.id] = bookings,
          );
        }

        // Check if emit is still valid before calling
        if (!emit.isDone) {
          statsResult.fold(
            (failure) => emit(HotelsLoaded(
              hotels: hotels,
              hotelBookings: hotelBookings,
              selectedFilter: 'All',
            )),
            (stats) => emit(HotelsLoaded(
              hotels: hotels,
              stats: stats,
              hotelBookings: hotelBookings,
              selectedFilter: 'All',
            )),
          );
        }
      },
    );
  }

  Future<void> _onLoadOwnerStats(
    LoadOwnerStats event,
    Emitter<HotelsState> emit,
  ) async {
    if (state is HotelsLoaded) {
      final currentState = state as HotelsLoaded;
      final result = await getOwnerStats(event.ownerId);

      result.fold(
        (failure) => emit(const HotelsError('Failed to load stats')),
        (stats) => emit(currentState.copyWith(stats: stats)),
      );
    }
  }

  Future<void> _onLoadHotelBookings(
    LoadHotelBookings event,
    Emitter<HotelsState> emit,
  ) async {
    if (state is HotelsLoaded) {
      final currentState = state as HotelsLoaded;
      final result = await getHotelBookings(
        GetHotelBookingsParams(hotelId: event.hotelId, limit: event.limit),
      );

      result.fold(
        (failure) => emit(const HotelsError('Failed to load bookings')),
        (bookings) {
          final updatedBookings = Map<String, List<BookingEntity>>.from(currentState.hotelBookings);
          updatedBookings[event.hotelId] = bookings;
          emit(currentState.copyWith(hotelBookings: updatedBookings));
        },
      );
    }
  }

  void _onFilterHotelsChanged(
    FilterHotelsChanged event,
    Emitter<HotelsState> emit,
  ) {
    if (state is HotelsLoaded) {
      final currentState = state as HotelsLoaded;
      emit(currentState.copyWith(selectedFilter: event.filter));
    }
  }
}
