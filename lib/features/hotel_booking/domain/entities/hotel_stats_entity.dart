import 'package:equatable/equatable.dart';

class HotelStatsEntity extends Equatable {
  final int totalHotels;
  final int totalBookings;
  final double totalRevenue;

  const HotelStatsEntity({
    required this.totalHotels,
    required this.totalBookings,
    required this.totalRevenue,
  });

  @override
  List<Object> get props => [totalHotels, totalBookings, totalRevenue];
}
