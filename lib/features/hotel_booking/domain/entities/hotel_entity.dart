import 'package:equatable/equatable.dart';

class HotelEntity extends Equatable {
  final String id;
  final String name;
  final String location;
  final String image;
  final double price;
  final List<String> services;

  const HotelEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.price,
    required this.services,
  });

  @override
  List<Object> get props => [id, name, location, image, price, services];
}
