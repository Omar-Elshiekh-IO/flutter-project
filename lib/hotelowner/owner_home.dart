import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/hotelowner/hotel_detail.dart';
import 'package:flutter_project/services/database.dart';
import 'package:flutter_project/services/widget_support.dart';

class OwnerHome extends StatefulWidget {
  const OwnerHome({super.key});

  @override
  State<OwnerHome> createState() => _OwnerHomeState();
}

class _OwnerHomeState extends State<OwnerHome> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Blue background
      body: 
      SafeArea(
        child: Column(
          children: [
            // Top title stays on blue
            Padding(
              padding: const EdgeInsets.only(top: 40.0, bottom: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Admin Dashboard",
                    style: AppWidget.boldwhitetextstyle(26.0),
                  ),
                ],
              ),
            ),

            // White container takes the rest of the screen
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.0),
                    topRight: Radius.circular(30.0),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Add New Hotel Button
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HotelDetail(),
                              ),
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 10.0,
                            ),
                            padding: const EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.add, color: Colors.white),
                                const SizedBox(width: 10),
                                Text(
                                  "Add New Hotel",
                                  style: AppWidget.whitetextstyle(18.0),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Listed Hotels Title
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Text(
                            "Listed Hotels",
                            style: AppWidget.headlinetextstyle(22.0),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // StreamBuilder to fetch hotels
                        StreamBuilder<QuerySnapshot>(
                          stream: DatabaseMethods().getallHotels(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(child: CircularProgressIndicator());
                            }

                            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                              return const Padding(
                                padding: EdgeInsets.all(20.0),
                                child: Text("No hotels available."),
                              );
                            }

                            final hotelDocs = snapshot.data!.docs;

                            return Column(
                              children: hotelDocs.map((doc) {
                                final hotelData = doc.data() as Map<String, dynamic>;
                                return _buildHotelCard(
                                  context,
                                  hotelData['HotelName']?.toString() ?? 'Hotel',
                                  hotelData['HotelCharges']?.toString() ?? '\$0',
                                  hotelData['HotelAddress']?.toString() ?? 'Address not available',
                                  hotelData['Image']?.toString() ?? '',
                                  isAsset: false,
                                  wifi: hotelData['WiFi']?.toString() ?? '',
                                  tv: hotelData['TV']?.toString() ?? '',
                                  kitchen: hotelData['Kitchen']?.toString() ?? '',
                                  bathroom: hotelData['Bathroom']?.toString() ?? '',
                                  desc: hotelData['HotelDesc']?.toString() ?? '',
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Hotel card builder
  Widget _buildHotelCard(
    BuildContext context,
    String name,
    String charges,
    String address,
    String image, {
    bool isAsset = true,
    String wifi = '',
    String tv = '',
    String kitchen = '',
    String bathroom = '',
    String desc = '',
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: (image.isNotEmpty)
              ? (isAsset
                  ? Image.asset(image, width: 60, height: 60, fit: BoxFit.cover)
                  : Image.network(image, width: 60, height: 60, fit: BoxFit.cover))
              : Container(
                  width: 60,
                  height: 60,
                  color: Colors.grey[300],
                  child: const Icon(Icons.camera_alt, color: Colors.grey, size: 30),
                ),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$address\nCharges: $charges"),
      ),
    );
  }
}
