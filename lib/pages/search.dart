import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HotelSearchPage extends StatefulWidget {
  const HotelSearchPage({super.key});

  @override
  State<HotelSearchPage> createState() => _HotelSearchPageState();
}

class _HotelSearchPageState extends State<HotelSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String query = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Hotels"), backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search TextField
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  query = value.trim().toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: "Enter hotel name...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
            const SizedBox(height: 20),

            // StreamBuilder to fetch hotels like admin page
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('Hotel').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Convert documents to Map
                  final hotels = snapshot.data!.docs.map((doc) {
                    return doc.data() as Map<String, dynamic>? ?? {};
                  }).toList();

                  // Filter hotels by query (substring match)
                  final filteredHotels = query.isEmpty
                      ? hotels
                      : hotels.where((hotel) {
                          final name = (hotel['HotelName'] ?? '').toString().toLowerCase();
                          return name.contains(query);
                        }).toList();

                  if (filteredHotels.isEmpty) {
                    return const Center(child: Text("No hotels found"));
                  }

                  return ListView.builder(
                    itemCount: filteredHotels.length,
                    itemBuilder: (context, index) {
                      final hotelData = filteredHotels[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        child: ListTile(
                          leading: (hotelData['Image'] != null && hotelData['Image'] != '')
                              ? Image.network(hotelData['Image'], width: 60, height: 60, fit: BoxFit.cover)
                              : Container(
                                  width: 60,
                                  height: 60,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.camera_alt, color: Colors.grey),
                                ),
                          title: Text(hotelData['HotelName'] ?? 'Hotel Name'),
                          subtitle: Text(hotelData['HotelAddress'] ?? 'Address'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
