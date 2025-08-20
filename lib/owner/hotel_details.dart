import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hotel_booking/utils/core/app_styles.dart';
import 'package:hotel_booking/widgets/custom_text_form_field.dart';
import 'package:image_picker/image_picker.dart';

class HotelsDetails extends StatefulWidget {
  const HotelsDetails({super.key});

  @override
  State<HotelsDetails> createState() => _HotelsDetailsState();
}

class _HotelsDetailsState extends State<HotelsDetails> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final List<String> availableServices = [
    "Free Wi-Fi",
    "Swimming Pool",
    "Gym",
    "Parking",
    "Airport Shuttle",
    "Breakfast Included"
  ];

  Map<String, bool> selectedServices = {};

  @override
  void initState() {
    super.initState();
    for (var service in availableServices) {
      selectedServices[service] = false;
    }
  }

  Future<void> _pickImageFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  Future<void> _pickImageFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  Future<void> _uploadHotelToFirestore() async {
    final name = nameController.text.trim();
    final price = double.tryParse(priceController.text.trim());
    final location = locationController.text.trim();

    if (name.isEmpty || price == null || location.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final selected = selectedServices.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();
    final ownerId = FirebaseAuth.instance.currentUser?.uid;
    await FirebaseFirestore.instance.collection('hotels').add({
      'name': name,
      'price': price,
      'location': location,
      'image':
          'assets/images/hotel1.jpg', // لو كنت تريد رفع الصورة لاحقًا غير هذا
      'services': selected,
      'ownerId': ownerId,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Hotel added successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            const Center(
              child: Text(
                "Hotel Details",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: _image != null
                  ? Image.file(_image!, fit: BoxFit.cover)
                  : const Center(child: Text("No image selected")),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hotel name",
                      style: AppStyles.headlineTextStyle(22)
                          .copyWith(color: Colors.white)),
                  CustomTextFormField(
                    controller: nameController,
                    prefixIcon: const Icon(Icons.apartment),
                  ),
                  Text("Hotel room charges",
                      style: AppStyles.headlineTextStyle(22)
                          .copyWith(color: Colors.white)),
                  CustomTextFormField(
                    controller: priceController,
                    inputType: TextInputType.number,
                    prefixIcon: const Icon(Icons.attach_money),
                  ),
                  Text("Hotel address",
                      style: AppStyles.headlineTextStyle(22)
                          .copyWith(color: Colors.white)),
                  CustomTextFormField(
                    controller: locationController,
                    prefixIcon: const Icon(Icons.edit_location),
                  ),
                  const SizedBox(height: 10),
                  Text("What services you want to offer?",
                      style: AppStyles.headlineTextStyle(22)
                          .copyWith(color: Colors.white)),
                  const SizedBox(height: 10),
                  ...availableServices.map((service) {
                    return CheckboxListTile(
                      title: Text(service,
                          style: const TextStyle(color: Colors.white)),
                      value: selectedServices[service] ?? false,
                      activeColor: Colors.white,
                      checkColor: Colors.black,
                      onChanged: (bool? value) {
                        setState(() {
                          selectedServices[service] = value!;
                        });
                      },
                    );
                  }),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: _uploadHotelToFirestore,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text("Add",
                            style: AppStyles.normalTextStyle(18)
                                .copyWith(color: Colors.black)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, -2))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: _pickImageFromCamera,
              icon: const Icon(Icons.camera_alt),
              tooltip: "Camera",
              color: Colors.black,
              iconSize: 30,
            ),
            IconButton(
              onPressed: _pickImageFromGallery,
              icon: const Icon(Icons.attach_file),
              tooltip: "Gallery",
              color: Colors.black,
              iconSize: 30,
            ),
          ],
        ),
      ),
    );
  }
}
