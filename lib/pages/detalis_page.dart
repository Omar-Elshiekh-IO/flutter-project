import 'package:flutter/material.dart';
import 'package:flutter_project/services/widget_support.dart';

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
  
  DetalisPage({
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
  final TextEditingController guestController = TextEditingController(text: "1");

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
      initialDate: checkOutDate ?? (checkInDate ?? DateTime.now().add(const Duration(days: 1))),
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
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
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
    final pricePerNight = double.tryParse(widget.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 20.0;
    return nights * pricePerNight;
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
                        : Image.asset(
                            "images/hotel-1.jpg",
                            fit: BoxFit.cover,
                          ),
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
                        child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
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
                  Text(
                    widget.name,
                    style: AppWidget.headlinetextstyle(22),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.price,
                    style: AppWidget.headlinetextstyle(20),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.blue, size: 20),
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

            Divider(),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("What this place offers",
                      style: AppWidget.headlinetextstyle(20)),
                  const SizedBox(height: 15),

                  if (widget.wifi == "True")
                    const Row(
                      children: [
                        Icon(Icons.wifi, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("WiFi", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  if (widget.wifi == "True") const SizedBox(height: 15),

                  if (widget.tv == "True")
                    const Row(
                      children: [
                        Icon(Icons.tv, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("TV", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  if (widget.tv == "True") const SizedBox(height: 15),

                  if (widget.kitchen == "True")
                    const Row(
                      children: [
                        Icon(Icons.kitchen, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("Kitchen", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  if (widget.kitchen == "True") const SizedBox(height: 15),

                  if (widget.bathroom == "True")
                    const Row(
                      children: [
                        Icon(Icons.bathroom, color: Colors.blue),
                        SizedBox(width: 10),
                        Text("Bathroom", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  if (widget.bathroom == "True") const SizedBox(height: 15),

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
                    widget.desc.isNotEmpty
                        ? widget.desc
                        : "No description available for this hotel.",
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
                    if (_calculateNights() > 0)
                      Text(
                        "\$${_calculateTotalPrice().toStringAsFixed(0)} for ${_calculateNights()} ${_calculateNights() == 1 ? 'night' : 'nights'}",
                        style: AppWidget.headlinetextstyle(18),
                      )
                    else
                      Text(
                        "Select dates to see total price",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                    const SizedBox(height: 20),

                    // Check-in
                    Text("Check-in Date",
                        style: AppWidget.headlinetextstyle(16)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _selectCheckInDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400, width: 1),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month, color: Colors.blue),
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

                    // Check-out
                    Text("Check-out Date",
                        style: AppWidget.headlinetextstyle(16)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: checkInDate == null
                          ? () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please select check-in date first"),
                                ),
                              );
                            }
                          : _selectCheckOutDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400, width: 1),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month, color: Colors.blue),
                            const SizedBox(width: 10),
                            Text(
                              _formatDate(checkOutDate),
                              style: AppWidget.headlinetextstyle(14),
                            ),
                          ],
                        ),
                      ),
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
                      child: TextField(
                        controller: guestController,
                        decoration: const InputDecoration(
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
                        onPressed: () {
                          if (checkInDate == null || checkOutDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please select check-in and check-out dates"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (_calculateNights() <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Check-out date must be after check-in date"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Booking confirmed for ${widget.name}! Total: \$${_calculateTotalPrice().toStringAsFixed(0)}",
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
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
