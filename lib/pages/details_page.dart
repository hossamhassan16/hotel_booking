import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';
import 'package:hotel_booking/widgets/booking_button.dart';
import 'package:intl/intl.dart';

class DetailsPage extends StatefulWidget {
  final String hotelId;
  final String image;
  final String name;
  final String location;
  final double price;
  final List<String> services;

  const DetailsPage({
    super.key,
    required this.image,
    required this.name,
    required this.location,
    required this.price,
    required this.services,
    required this.hotelId,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  DateTime? checkInDate;
  DateTime? checkOutDate;
  int guests = 1;
  double totalPrice = 0;

  @override
  void initState() {
    super.initState();
    totalPrice = widget.price;
  }

  void updateTotalPrice() {
    final days = checkOutDate != null && checkInDate != null
        ? checkOutDate!.difference(checkInDate!).inDays
        : 1;
    setState(() {
      totalPrice = widget.price * guests * (days > 0 ? days : 1);
    });
  }

  Future<void> pickDate({required bool isCheckIn}) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (selected != null) {
      setState(() {
        if (isCheckIn) {
          checkInDate = selected;
          if (checkOutDate != null && selected.isAfter(checkOutDate!)) {
            checkOutDate = null;
          }
        } else {
          checkOutDate = selected;
        }
      });
      updateTotalPrice();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d, yyyy');

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top image + back button
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    widget.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.arrow_back),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Hotel info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Text(widget.name, style: AppStyles.headlineTextStyle(24)),
                  const SizedBox(height: 4),
                  Text(widget.location, style: AppStyles.normalTextStyle(16)),
                  const Divider(thickness: 2),
                  const SizedBox(
                    height: 10,
                  ),
                  // Services section
                  Text("What is this place offers?",
                      style: AppStyles.headlineTextStyle(20)),
                  const SizedBox(height: 10),
                  ...widget.services.map((s) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child:
                            Text("• $s", style: AppStyles.normalTextStyle(16)),
                      )),
                  const SizedBox(height: 20),

                  // Check-in and Check-out
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => pickDate(isCheckIn: true),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  checkInDate == null
                                      ? "Check-in"
                                      : dateFormat.format(checkInDate!),
                                  style: AppStyles.normalTextStyle(16),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => pickDate(isCheckIn: false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_month, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  checkOutDate == null
                                      ? "Check-out"
                                      : dateFormat.format(checkOutDate!),
                                  style: AppStyles.normalTextStyle(16),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Guests input
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Number of Guests",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onChanged: (value) {
                      final val = int.tryParse(value);
                      if (val != null && val > 0) {
                        setState(() {
                          guests = val;
                          updateTotalPrice();
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 20),

                  // Total Price
                  Text(
                    "Total Price: \$${totalPrice.toStringAsFixed(2)}",
                    style: AppStyles.headlineTextStyle(20),
                  ),
                  const SizedBox(height: 80),

                  // Book Now button
                  BookingButton(
                    checkInDate: checkInDate,
                    checkOutDate: checkOutDate,
                    hotelId: widget.hotelId,
                    totalPrice: totalPrice,
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
