import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_booking/models/hotel_model.dart';
import 'package:hotel_booking/widgets/hotel_card.dart';

class HotelsStreamBuilder extends StatelessWidget {
  const HotelsStreamBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('hotels').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No hotels found.'));
        }

        final hotels = snapshot.data!.docs.map((doc) {
          return HotelModel.fromDocument(doc); // ✅ بدل fromJson
        }).toList();

        return SizedBox(
          height: 310,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hotels.length,
            itemBuilder: (context, index) {
              final hotel = hotels[index];
              return HotelCard(
                hotelId: hotel.id,
                name: hotel.name,
                image: hotel.image,
                location: hotel.location,
                price: hotel.price,
                services: hotel.services, // ✅ Passed dynamically!
              );
            },
          ),
        );
      },
    );
  }
}
