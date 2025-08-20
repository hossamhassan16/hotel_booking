import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BookingButton extends StatelessWidget {
  const BookingButton({
    super.key,
    required this.checkInDate,
    required this.checkOutDate,
    required this.hotelId,
    required this.totalPrice,
  });

  final DateTime? checkInDate;
  final DateTime? checkOutDate;
  final String hotelId;
  final double totalPrice;

  Future<void> _makePaymentAndBook(BuildContext context) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ You must be logged in to book.")),
        );
        return;
      }

      final userEmail = user.email!;
      final userId = user.uid;
      final amountInCents = (totalPrice * 100).toInt();

      // Step 1: Create Stripe Payment Intent
      const secretKey =
          'sk_test_51RdgOcBCJLT3LwwbGuNnBvUm8vGOx4M1Cinpi1pzPsaG55gmMBBAZOhrACBtLeWW6lzxJMPdMGXV5oidWqVwQ3Ae00FySbB2hg';
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: {
          'amount': amountInCents.toString(),
          'currency': 'usd',
          'payment_method_types[]': 'card'
        },
      );

      final body = jsonDecode(response.body);
      final clientSecret = body['client_secret'];

      // Step 2: Show Stripe Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Hotel Booking',
          style: ThemeMode.light,
          billingDetails: BillingDetails(
            name: userEmail,
            email: userEmail,
          ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      // ✅ Payment success — Save booking in 3 places
      final bookingData = {
        'checkInDate': checkInDate?.toIso8601String(),
        'checkOutDate': checkOutDate?.toIso8601String(),
        'userEmail': userEmail,
        'userId': userId,
        'hotelId': hotelId,
        'totalPrice': totalPrice,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final firestore = FirebaseFirestore.instance;

      // 1. Save in hotel-specific collection
      await firestore
          .collection('hotels')
          .doc(hotelId)
          .collection('bookings')
          .add(bookingData);

      // 2. Save in global "bookings"
      await firestore.collection('bookings').add(bookingData);

      // 3. Save in user's personal history
      await firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .add(bookingData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Booking Completed and Saved")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Payment failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          if (checkInDate == null || checkOutDate == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("⚠️ Please select check-in and check-out dates"),
              ),
            );
            return;
          }
          _makePaymentAndBook(context);
        },
        child: const Text("Book Now",
            style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}
