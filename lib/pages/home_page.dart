import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';
import 'package:hotel_booking/widgets/header_section.dart';
import 'package:hotel_booking/widgets/hotels_stream_builder.dart';
import 'package:hotel_booking/widgets/places_stream_builder.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const String routeName = "home_page";
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 241, 241),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderSection(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "The most relevant",
                style: AppStyles.headlineTextStyle(22),
              ),
            ),
            const SizedBox(height: 20),
            const HotelsStreamBuilder(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Discover new places",
                style: AppStyles.headlineTextStyle(22),
              ),
            ),
            const SizedBox(height: 20),
            const PlacesStreamBuilder(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
