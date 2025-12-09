import 'package:flutter/material.dart';
import 'package:flutter_project/services/widget_support.dart';

class DetalisPage extends StatefulWidget {
  const DetalisPage({super.key});

  @override
  State<DetalisPage> createState() => _DetalisPageState();
}

class _DetalisPageState extends State<DetalisPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Stack(
              children: [
                SizedBox(
                  height: 280,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    child: Image.asset(
                      "images/hotel-1.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 45,
                  left: 15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hotel Beach",
                      style: AppWidget.headlinetextstyle(22)),
                  const SizedBox(height: 5),
                  Text("\$20", style: AppWidget.headlinetextstyle(20)),
                ],
              ),
            ),

            Divider(),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("What this place offers",
                      style: AppWidget.headlinetextstyle(20)),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.wifi, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text("WiFi", style: AppWidget.headlinetextstyle(16)),
                    ],
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.tv, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text("HDTV", style: AppWidget.headlinetextstyle(16)),
                    ],
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.kitchen, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text("Kitchen", style: AppWidget.headlinetextstyle(16)),
                    ],
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(Icons.bathroom, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text("Bathroom", style: AppWidget.headlinetextstyle(16)),
                    ],
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),

            Divider(),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("About this place",
                      style: AppWidget.headlinetextstyle(20)),
                  const SizedBox(height: 10),
                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                    "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                    "when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
                    style: AppWidget.headlinetextstyle(14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.15),
                      blurRadius: 8,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // price
                    Text("\$100 for 4 nights",
                        style: AppWidget.headlinetextstyle(18)),
                    const SizedBox(height: 20),

                    // Check-in
                    Text("Check-in Date",
                        style: AppWidget.headlinetextstyle(16)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, color: Colors.blue),
                        const SizedBox(width: 10),
                        Text("02, Apr 2025",
                            style: AppWidget.headlinetextstyle(14)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Check-out
                    Text("Check-out Date",
                        style: AppWidget.headlinetextstyle(16)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, color: Colors.blue),
                        const SizedBox(width: 10),
                        Text("05, Apr 2025",
                            style: AppWidget.headlinetextstyle(14)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // guests
                    Text("Number of Guests",
                        style: AppWidget.headlinetextstyle(16)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: Colors.grey.shade400, width: 1),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "1",
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Book now button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Book Now",
                          style: TextStyle(color: Colors.white, fontSize: 17),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
