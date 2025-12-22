import 'package:flutter/material.dart';
import 'package:flutter_project/services/widget_support.dart';
import 'package:flutter_project/pages/detalis_page.dart';
import 'package:flutter_project/services/database.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 241, 241),
      body: SingleChildScrollView(
        child: SizedBox(
          child: Column(
            children: [
              SizedBox(
                height: 320,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                      child: Image.asset(
                        "images/home.jpg",
                        width: size.width,
                        height: 320,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Container(
                      width: size.width,
                      height: 320,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(32),
                          bottomRight: Radius.circular(32),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black54,
                            Colors.transparent,
                            Colors.black87,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Egypt, Cairo",
                                style: AppWidget.whitetextstyle(18),
                              ),
                              const Spacer(),
                            ],
                          ),

                          const SizedBox(height: 24),

                          Text(
                            "Discover\nThe Beauty\nOf Egypt",
                            style: AppWidget.whitetextstyle(26),
                          ),

                          const Spacer(),

                          Material(
                            elevation: 8,
                            borderRadius: BorderRadius.circular(30),
                            child: TextField(
                              cursorColor: Colors.grey[800],
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 16,
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                prefixIcon: const Icon(Icons.search),
                                hintText: "Search places...",
                                hintStyle: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 16,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "The most relevant",
                  style: AppWidget.headlinetextstyle(22.0),
                ),
              ),
              SizedBox(height: 20.0),
              SizedBox(
                height: 330,
                child: StreamBuilder<QuerySnapshot>(
                  stream: DatabaseMethods().getallHotels(),
                  builder: (context, snapshot) {
                    List<Widget> hotelCards = [
                      // Static hotel 1
                      _buildHotelCard(
                        context,
                        "grand hotel",
                        "\$20",
                        "Near the beach, Marasi",
                        "images/hotel-1.jpg",
                        isAsset: true,
                        wifi: 'True',
                        tv: 'True',
                        kitchen: 'True',
                        bathroom: 'True',
                        desc: 'A beautiful hotel near the beach with all amenities.',
                      ),
                      // Static hotel 2
                      _buildHotelCard(
                        context,
                        "grand hotel",
                        "\$20",
                        "Near the beach, Marasi",
                        "images/hotel-2.jpg",
                        isAsset: true,
                        wifi: 'True',
                        tv: 'True',
                        kitchen: 'True',
                        bathroom: 'True',
                        desc: 'A beautiful hotel near the beach with all amenities.',
                      ),
                      // Static hotel 3
                      _buildHotelCard(
                        context,
                        "grand hotel",
                        "\$20",
                        "Near the beach, Marasi",
                        "images/hotel-3.jpg",
                        isAsset: true,
                        wifi: 'True',
                        tv: 'True',
                        kitchen: 'True',
                        bathroom: 'True',
                        desc: 'A beautiful hotel near the beach with all amenities.',
                      ),
                    ];

                    // Add dynamic hotels from database
                    if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                      for (var doc in snapshot.data!.docs) {
                        try {
                          Map<String, dynamic>? hotelData = doc.data() as Map<String, dynamic>?;
                          if (hotelData != null) {
                            hotelCards.add(
                              _buildHotelCard(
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
                              ),
                            );
                          }
                        } catch (e) {
                          // Skip invalid hotel data
                          continue;
                        }
                      }
                    }

                    return ListView(
                      scrollDirection: Axis.horizontal,
                      children: hotelCards,
                    );
                  },
                ),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  "Discover new places",
                  style: AppWidget.headlinetextstyle(22.0),
                ),
              ),
              SizedBox(height: 20.0),
              Container(
                margin: EdgeInsets.only(left: 20.0),
                height: 280,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5.0),
                      child: Material(
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(30.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  "images/Prague.jpg",
                                  height: 200,
                                  width: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(height: 10.0),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Text(
                                  "Prague",
                                  style: AppWidget.headlinetextstyle(20.0),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.hotel, color: Colors.blue),
                                    SizedBox(width: 5.0),
                                    Text(
                                      "10 Hotels",
                                      style: AppWidget.normaltextstyle(18.0),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 20.0, bottom: 5.0),
                      child: Material(
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(30.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  "images/architecture.jpg",
                                  height: 200,
                                  width: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(height: 10.0),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Text(
                                  "Italy",
                                  style: AppWidget.headlinetextstyle(20.0),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.hotel, color: Colors.blue),
                                    SizedBox(width: 5.0),
                                    Text(
                                      "8 Hotels",
                                      style: AppWidget.normaltextstyle(18.0),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 20.0),
                      child: Material(
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(30.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  "images/prague-2.jpg",
                                  height: 200,
                                  width: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(height: 10.0),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Text(
                                  "Germany",
                                  style: AppWidget.headlinetextstyle(20.0),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.hotel, color: Colors.blue),
                                    SizedBox(width: 5.0),
                                    Text(
                                      "12 Hotels",
                                      style: AppWidget.normaltextstyle(18.0),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 20.0),
                      child: Material(
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(30.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  "images/transamerica-pyramid.jpg",
                                  height: 200,
                                  width: 180,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(height: 10.0),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Text(
                                  "Egypt",
                                  style: AppWidget.headlinetextstyle(20.0),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.hotel, color: Colors.blue),
                                    SizedBox(width: 5.0),
                                    Text(
                                      "6 Hotels",
                                      style: AppWidget.normaltextstyle(18.0),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50.0),
            ],
          ),
        ),
      ),
      // From 0 => 56 minutes in the video Coded by Abdelrahman Yasser
    );
  }

  Widget _buildHotelCard(
    BuildContext context,
    String hotelName,
    String price,
    String location,
    String imagePath,
    {required bool isAsset,
    String wifi = '',
    String tv = '',
    String kitchen = '',
    String bathroom = '',
    String desc = ''}
  ) {
    final cardWidth = MediaQuery.of(context).size.width / 1.5;
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetalisPage(
              name: hotelName,
              address: location,
              price: price,
              wifi: wifi,
              tv: tv,
              kitchen: kitchen,
              bathroom: bathroom,
              desc: desc,
              imageUrl: isAsset ? '' : imagePath,
            ),
          ),
        );
      },
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.only(left: 20.0, bottom: 5.0),
        child: Material(
          elevation: 2.0,
          borderRadius: BorderRadius.circular(30.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: SizedBox(
                    width: cardWidth,
                    height: 230,
                    child: isAsset
                        ? Image.asset(
                            imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.hotel,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          )
                        : imagePath.isNotEmpty
                            ? Image.network(
                                imagePath,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.hotel,
                                      size: 50,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    color: Colors.grey[200],
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded /
                                                loadingProgress.expectedTotalBytes!
                                            : null,
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.hotel,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                  ),
                ),
                const SizedBox(height: 10.0),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          hotelName.isNotEmpty ? hotelName : 'Hotel',
                          style: AppWidget.headlinetextstyle(22.0),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Text(
                        price.isNotEmpty ? price : '\$0',
                        style: AppWidget.headlinetextstyle(25.0),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5.0),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 30.0,
                      ),
                      const SizedBox(width: 5.0),
                      Expanded(
                        child: Text(
                          location.isNotEmpty ? location : 'Address not available',
                          style: AppWidget.normaltextstyle(18.0),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

