import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';

class PlaceCard extends StatelessWidget {
  final String image;
  final String name;
  final int numberOfHotels;

  const PlaceCard({
    super.key,
    required this.image,
    required this.name,
    required this.numberOfHotels,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20, bottom: 5),
      width: 200,
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  image,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(name, style: AppStyles.headlineTextStyle(20)),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    const Icon(Icons.apartment, color: Colors.blue),
                    const SizedBox(width: 5),
                    Text(
                      '$numberOfHotels Hotels',
                      style: AppStyles.normalTextStyle(16),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
