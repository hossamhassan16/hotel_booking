import 'package:equatable/equatable.dart';

abstract class HotelsEvent extends Equatable {
  const HotelsEvent();

  @override
  List<Object> get props => [];
}

class LoadOwnerHotels extends HotelsEvent {
  final String ownerId;

  const LoadOwnerHotels(this.ownerId);

  @override
  List<Object> get props => [ownerId];
}

class LoadOwnerStats extends HotelsEvent {
  final String ownerId;

  const LoadOwnerStats(this.ownerId);

  @override
  List<Object> get props => [ownerId];
}

class LoadHotelBookings extends HotelsEvent {
  final String hotelId;
  final int? limit;

  const LoadHotelBookings(this.hotelId, {this.limit});

  @override
  List<Object> get props => [hotelId, limit ?? 0];
}

class FilterHotelsChanged extends HotelsEvent {
  final String filter;

  const FilterHotelsChanged(this.filter);

  @override
  List<Object> get props => [filter];
}
