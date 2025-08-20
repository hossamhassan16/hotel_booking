import 'package:cloud_firestore/cloud_firestore.dart';

class HotelModel {
  final String id;
  final String name;
  final String location;
  final String image;
  final double price;
  final List<String> services;

  HotelModel({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.price,
    required this.services,
  });

  factory HotelModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HotelModel(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      location: data['location'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      services: List<String>.from(data['services'] ?? []),
    );
  }
}
