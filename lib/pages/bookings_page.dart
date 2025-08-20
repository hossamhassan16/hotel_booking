import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hotel_booking/widgets/bookings_card.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Center(child: Text('Please login to view your bookings'));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Bookings",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("bookings")
            .where("userId", isEqualTo: user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No bookings yet."));
          }

          final bookings = snapshot.data!.docs;

          return ListView.builder(
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index].data() as Map<String, dynamic>;
              final checkIn = DateTime.parse(booking['checkInDate']);
              final checkOut = DateTime.parse(booking['checkOutDate']);
              final totalPrice = booking['totalPrice'];
              final hotelId = booking['hotelId'];
              final guests = booking['guests'] ?? 1;

              // 👇 FutureBuilder to get hotel info
              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('hotels')
                    .doc(hotelId)
                    .get(),
                builder: (context, hotelSnapshot) {
                  if (!hotelSnapshot.hasData) {
                    return const SizedBox(); // Or loading card
                  }

                  final hotelData =
                      hotelSnapshot.data!.data() as Map<String, dynamic>;
                  final hotelName = hotelData['name'] ?? 'Unknown Hotel';

                  return BookingsCard(
                    hotelName: hotelName,
                    checkIn: checkIn,
                    checkOut: checkOut,
                    totalPrice: totalPrice,
                    guests: guests,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
