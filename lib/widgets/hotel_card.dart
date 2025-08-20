import 'package:flutter/material.dart';
import 'package:hotel_booking/pages/details_page.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';

class HotelCard extends StatelessWidget {
  final String hotelId;
  final String image;
  final String name;
  final String location;
  final double price;
  final List<String> services; // ✅ Store it here

  const HotelCard({
    super.key,
    required this.image,
    required this.name,
    required this.location,
    required this.price,
    required this.services,
    required this.hotelId, // ✅ Accept as parameter
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(
              hotelId: hotelId,
              image: image,
              name: name,
              location: location,
              price: price,
              services: services, // ✅ Pass dynamic services here
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(left: 20, bottom: 5),
        width: MediaQuery.of(context).size.width * 0.8,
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
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: AppStyles.headlineTextStyle(20),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '\$${price.toStringAsFixed(0)}',
                        style: AppStyles.headlineTextStyle(20),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 22,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          location,
                          style: AppStyles.normalTextStyle(16),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
