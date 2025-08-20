import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/hotel_model.dart';
import '../models/booking_model.dart';

abstract class HotelRemoteDataSource {
  Future<List<HotelModel>> getOwnerHotels(String ownerId);
  Future<List<BookingModel>> getHotelBookings(String hotelId, {int? limit});
  Future<void> addHotel(HotelModel hotel, String ownerId);
  Future<void> updateHotel(HotelModel hotel);
  Future<void> deleteHotel(String hotelId);
}

class HotelRemoteDataSourceImpl implements HotelRemoteDataSource {
  final FirebaseFirestore firestore;

  HotelRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<HotelModel>> getOwnerHotels(String ownerId) async {
    try {
      final querySnapshot = await firestore
          .collection('hotels')
          .where('ownerId', isEqualTo: ownerId)
          .get();

      return querySnapshot.docs
          .map((doc) => HotelModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch owner hotels: $e');
    }
  }

  @override
  Future<List<BookingModel>> getHotelBookings(String hotelId, {int? limit}) async {
    try {
      Query query = firestore
          .collection('hotels')
          .doc(hotelId)
          .collection('bookings')
          .orderBy('createdAt', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final querySnapshot = await query.get();

      return querySnapshot.docs
          .map((doc) => BookingModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch hotel bookings: $e');
    }
  }

  @override
  Future<void> addHotel(HotelModel hotel, String ownerId) async {
    try {
      final data = hotel.toFirestore();
      data['ownerId'] = ownerId;
      data['createdAt'] = FieldValue.serverTimestamp();
      
      await firestore.collection('hotels').add(data);
    } catch (e) {
      throw Exception('Failed to add hotel: $e');
    }
  }

  @override
  Future<void> updateHotel(HotelModel hotel) async {
    try {
      await firestore
          .collection('hotels')
          .doc(hotel.id)
          .update(hotel.toFirestore());
    } catch (e) {
      throw Exception('Failed to update hotel: $e');
    }
  }

  @override
  Future<void> deleteHotel(String hotelId) async {
    try {
      await firestore.collection('hotels').doc(hotelId).delete();
    } catch (e) {
      throw Exception('Failed to delete hotel: $e');
    }
  }
}
