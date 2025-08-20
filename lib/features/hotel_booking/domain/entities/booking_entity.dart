import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {
  final String id;
  final String hotelId;
  final String userId;
  final String userEmail;
  final String checkInDate;
  final String checkOutDate;
  final double totalPrice;
  final String status;
  final DateTime createdAt;

  const BookingEntity({
    required this.id,
    required this.hotelId,
    required this.userId,
    required this.userEmail,
    required this.checkInDate,
    required this.checkOutDate,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object> get props => [
        id,
        hotelId,
        userId,
        userEmail,
        checkInDate,
        checkOutDate,
        totalPrice,
        status,
        createdAt,
      ];
}
