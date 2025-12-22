import 'package:flutter/material.dart';
import 'package:flutter_project/services/widget_support.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_project/services/database.dart';
import 'package:intl/intl.dart';

class DetalisPage extends StatefulWidget {
  final String name;
  final String price;
  final String wifi;
  final String address;
  final String tv;
  final String kitchen;
  final String bathroom;
  final String desc;
  final String imageUrl;

  const DetalisPage({
    super.key,
    required this.name,
    required this.address,
    required this.price,
    required this.wifi,
    required this.tv,
    required this.kitchen,
    required this.bathroom,
    required this.desc,
    this.imageUrl = '',
  });

  @override
  State<DetalisPage> createState() => _DetalisPageState();
}

class _DetalisPageState extends State<DetalisPage> {
  DateTime? checkInDate;
  DateTime? checkOutDate;
  final TextEditingController guestController = TextEditingController(
    text: "1",
  );
  bool isBooking = false;

  @override
  void dispose() {
    guestController.dispose();
    super.dispose();
  }

  Future<void> _selectCheckInDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != checkInDate) {
      setState(() {
        checkInDate = picked;
        // Reset checkout date if it's before the new check-in date
        if (checkOutDate != null && checkOutDate!.isBefore(picked)) {
          checkOutDate = null;
        }
      });
    }
  }

  Future<void> _selectCheckOutDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          checkOutDate ??
          (checkInDate ?? DateTime.now().add(const Duration(days: 1))),
      firstDate: checkInDate ?? DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != checkOutDate) {
      setState(() {
        checkOutDate = picked;
      });
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "Select date";
    return "${date.day.toString().padLeft(2, '0')}, ${_getMonthName(date.month)} ${date.year}";
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  int _calculateNights() {
    if (checkInDate != null && checkOutDate != null) {
      return checkOutDate!.difference(checkInDate!).inDays;
    }
    return 0;
  }

  double _calculateTotalPrice() {
    final nights = _calculateNights();
    if (nights <= 0) return 0.0;
    final pricePerNight =
        double.tryParse(widget.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 20.0;
    return nights * pricePerNight;
  }

  Future<void> _handleBooking() async {
    if (checkInDate == null || checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select dates"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_calculateNights() <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid date range"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => isBooking = true);

    try {
      // 1. Get User ID & Balance
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception("User not logged in");
      }

      // Find user doc similar to WalletPage logic
      String userId = user.uid;
      var query = await FirebaseFirestore.instance
          .collection("users")
          .where("Email", isEqualTo: user.email)
          .get();
      if (query.docs.isNotEmpty) {
        userId = query.docs.first.id;
      }

      // Get fresh wallet balance
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection("users")
          .doc(userId)
          .get();
      if (!userDoc.exists) throw Exception("User profile not found");

      var userData = userDoc.data() as Map<String, dynamic>;
      var balStr = userData['Wallet'] ?? userData['balance'] ?? "0";
      double currentBalance = double.tryParse(balStr.toString()) ?? 0.0;
      double totalCost = _calculateTotalPrice();

      // 2. Check Balance
      if (currentBalance < totalCost) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Insufficient funds! Balance: \$${currentBalance.toStringAsFixed(2)}, Cost: \$${totalCost.toStringAsFixed(2)}",
            ),
            backgroundColor: Colors.redAccent,
          ),
        );
        setState(() => isBooking = false);
        return;
      }

      // 3. Deduct Balance & Save
      double newBalance = currentBalance - totalCost;
      await DatabaseMethods().updateAmount(userId, newBalance.toString());

      // 4. Save Booking Record
      Map<String, dynamic> bookingInfo = {
        "hotel": widget.name,
        "image": widget.imageUrl,
        "total": totalCost.toStringAsFixed(2),
        "nights": _calculateNights(),
        "guests": guestController.text,
        "checkIn": checkInDate,
        "checkOut": checkOutDate,
        "dates":
            "${DateFormat('dd/MM').format(checkInDate!)} - ${DateFormat('dd/MM').format(checkOutDate!)}",
        "timestamp": DateTime.now(),
        "status": "Confirmed",
      };
      await DatabaseMethods().addBooking(userId, bookingInfo);

      // 5. Add Transaction Record
      Map<String, dynamic> transactionInfo = {
        "amount": totalCost.toString(),
        "type": "Debit",
        "note": "Booked ${widget.name}",
        "timestamp": DateTime.now(),
        "formattedDate": DateFormat('dd MMM yyyy').format(DateTime.now()),
      };
      await DatabaseMethods().addTransaction(userId, transactionInfo);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Booking Successful!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context); // Go back home
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => isBooking = false);
    }
  }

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
                    child: widget.imageUrl.isNotEmpty
                        ? Image.network(
                            widget.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                "images/hotel-1.jpg",
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : Image.asset("images/hotel-1.jpg", fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 45,
                  left: 15,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(50),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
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
                  Text(widget.name, style: AppWidget.headlinetextstyle(22)),
                  const SizedBox(height: 5),
                  Text(widget.price, style: AppWidget.headlinetextstyle(20)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 20,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.address,
                        style: AppWidget.normaltextstyle(16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What this place offers",
                    style: AppWidget.headlinetextstyle(20),
                  ),
                  const SizedBox(height: 15),
                  if (widget.wifi == "True")
                    const Row(
                      children: [
                        Icon(Icons.wifi, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          "WiFi",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  if (widget.wifi == "True") const SizedBox(height: 15),
                  if (widget.tv == "True")
                    const Row(
                      children: [
                        Icon(Icons.tv, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          "TV",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  if (widget.tv == "True") const SizedBox(height: 15),
                  if (widget.kitchen == "True")
                    const Row(
                      children: [
                        Icon(Icons.kitchen, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          "Kitchen",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  if (widget.kitchen == "True") const SizedBox(height: 15),
                  if (widget.bathroom == "True")
                    const Row(
                      children: [
                        Icon(Icons.bathroom, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          "Bathroom",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About this place",
                    style: AppWidget.headlinetextstyle(20),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.desc.isNotEmpty
                        ? widget.desc
                        : "No description available.",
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
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_calculateNights() > 0)
                      Text(
                        "\$${_calculateTotalPrice().toStringAsFixed(0)} for ${_calculateNights()} night(s)",
                        style: AppWidget.headlinetextstyle(18),
                      )
                    else
                      Text(
                        "Select dates to see price",
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    const SizedBox(height: 20),
                    Text(
                      "Check-in Date",
                      style: AppWidget.headlinetextstyle(16),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _selectCheckInDate,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.grey.shade400,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _formatDate(checkInDate),
                              style: AppWidget.headlinetextstyle(14),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Check-out Date",
                      style: AppWidget.headlinetextstyle(16),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: checkInDate == null
                          ? () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Select check-in first"),
                              ),
                            )
                          : _selectCheckOutDate,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.grey.shade400,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _formatDate(checkOutDate),
                              style: AppWidget.headlinetextstyle(14),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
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
                        onPressed: isBooking ? null : _handleBooking,
                        child: isBooking
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Book Now",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                ),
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
