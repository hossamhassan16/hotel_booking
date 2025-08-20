import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.hotelId,
    required super.userId,
    required super.userEmail,
    required super.checkInDate,
    required super.checkOutDate,
    required super.totalPrice,
    required super.status,
    required super.createdAt,
  });

  factory BookingModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BookingModel(
      id: doc.id,
      hotelId: data['hotelId'] ?? '',
      userId: data['userId'] ?? '',
      userEmail: data['userEmail'] ?? '',
      checkInDate: data['checkInDate'] ?? '',
      checkOutDate: data['checkOutDate'] ?? '',
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      status: data['status'] ?? 'pending',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'hotelId': hotelId,
      'userId': userId,
      'userEmail': userEmail,
      'checkInDate': checkInDate,
      'checkOutDate': checkOutDate,
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory BookingModel.fromEntity(BookingEntity entity) {
    return BookingModel(
      id: entity.id,
      hotelId: entity.hotelId,
      userId: entity.userId,
      userEmail: entity.userEmail,
      checkInDate: entity.checkInDate,
      checkOutDate: entity.checkOutDate,
      totalPrice: entity.totalPrice,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }
}
