import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';
import 'package:intl/intl.dart';

class BookingsCard extends StatelessWidget {
  const BookingsCard({
    super.key,
    required this.hotelName,
    required this.checkIn,
    required this.checkOut,
    required this.totalPrice,
    required this.guests,
  });

  final dynamic hotelName;
  final DateTime checkIn;
  final DateTime checkOut;
  final dynamic totalPrice;
  final int guests;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Material(
        elevation: 3,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hotelName, style: AppStyles.headlineTextStyle(18)),
                    const SizedBox(height: 8),
                    Text("Check-in: ${DateFormat.yMMMEd().format(checkIn)}",
                        style: AppStyles.normalTextStyle(16)),
                    Text("Check-out: ${DateFormat.yMMMEd().format(checkOut)}",
                        style: AppStyles.normalTextStyle(16)),
                    Text("Guests: $guests",
                        style: AppStyles.normalTextStyle(16)),
                    const SizedBox(height: 8),
                    Text(
                      "Total: \$${totalPrice.toStringAsFixed(2)}",
                      style: AppStyles.headlineTextStyle(16)
                          .copyWith(color: Colors.green),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
