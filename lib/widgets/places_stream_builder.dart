import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_booking/models/place_model.dart';
import 'package:hotel_booking/widgets/place_card.dart';

class PlacesStreamBuilder extends StatelessWidget {
  const PlacesStreamBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance.collection('places').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final placeList = snapshot.data!.docs.map((doc) {
          final data = doc.data();
          return PlaceModel.fromJson(data);
        }).toList();

        return SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: placeList.length,
            itemBuilder: (context, index) {
              final place = placeList[index];
              return PlaceCard(
                image: place.image,
                name: place.name,
                numberOfHotels: place.numberOfHotels,
              );
            },
          ),
        );
      },
    );
  }
}
