import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';
import 'package:hotel_booking/widgets/custom_search_bar.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          child: Image.asset(
            "assets/images/home.jpg",
            width: MediaQuery.of(context).size.width,
            height: 280,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.only(top: 40, left: 20),
          width: MediaQuery.of(context).size.width,
          height: 280,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            color: Color.fromARGB(50, 0, 0, 0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: Colors.white,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Egypt, Mansoura",
                    style: AppStyles.whiteTextStyle(18),
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                "Hey, Hossam! tell us where you want to go",
                style: AppStyles.whiteTextStyle(24),
              ),
              const SizedBox(
                height: 25,
              ),
              const CustomSearchBar()
            ],
          ),
        ),
      ],
    );
  }
}
