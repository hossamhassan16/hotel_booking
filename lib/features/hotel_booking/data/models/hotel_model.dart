import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/hotel_entity.dart';

class HotelModel extends HotelEntity {
  const HotelModel({
    required super.id,
    required super.name,
    required super.location,
    required super.image,
    required super.price,
    required super.services,
  });

  factory HotelModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HotelModel(
      id: doc.id,
      name: data['name'] ?? '',
      location: data['location'] ?? '',
      image: data['image'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      services: List<String>.from(data['services'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'location': location,
      'image': image,
      'price': price,
      'services': services,
    };
  }

  factory HotelModel.fromEntity(HotelEntity entity) {
    return HotelModel(
      id: entity.id,
      name: entity.name,
      location: entity.location,
      image: entity.image,
      price: entity.price,
      services: entity.services,
    );
  }
}
