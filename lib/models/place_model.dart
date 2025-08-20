class PlaceModel {
  final String name;
  final int numberOfHotels;
  final String image;

  PlaceModel({
    required this.name,
    required this.numberOfHotels,
    required this.image,
  });

  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      name: json['name'],
      numberOfHotels: json['numberOfHotels'],
      image: json['image'],
    );
  }
}
