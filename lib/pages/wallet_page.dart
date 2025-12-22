import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/services/database.dart';
import 'package:flutter_project/services/widget_support.dart';
import 'package:intl/intl.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  TextEditingController amountController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? userId;
  String? userName;
  String? userEmail;
  double walletBalance = 0.0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      // Logic to find user Doc ID - replicating ProfilePage logic
      // First try to find by Email since signup generates random ID
      var query = await FirebaseFirestore.instance
          .collection("users")
          .where("Email", isEqualTo: currentUser.email)
          .get();

      if (query.docs.isNotEmpty) {
        setState(() {
          userId = query.docs.first.id;
        });
      } else {
        // Fallback to uid if not found by email
        setState(() {
          userId = currentUser.uid;
        });
      }

      // Now listen to this user document
      _startListeningToWallet();
    }
  }

  void _startListeningToWallet() {
    if (userId == null) return;

    FirebaseFirestore.instance
        .collection("users")
        .doc(userId)
        .snapshots()
        .listen((snapshot) {
          if (snapshot.exists && mounted) {
            var data = snapshot.data() as Map<String, dynamic>;
            var bal = data['Wallet'] ?? data['balance'] ?? "0";
            setState(() {
              walletBalance = double.tryParse(bal.toString()) ?? 0.0;
              userName = data['Name'];
              isLoading = false;
            });
          }
        });
  }

  Future<void> _addFunds() async {
    if (amountController.text.isEmpty) return;
    if (userId == null) return;

    double amountToAdd = double.tryParse(amountController.text) ?? 0.0;
    if (amountToAdd <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid amount")),
      );
      return;
    }

    try {
      double newBalance = walletBalance + amountToAdd;

      // Update Wallet Balance
      await DatabaseMethods().updateAmount(userId!, newBalance.toString());

      // Add to Transaction History
      Map<String, dynamic> transactionInfo = {
        "amount": amountToAdd.toString(),
        "type": "Credit", // Money added
        "note": "Top Up",
        "timestamp": DateTime.now(),
        "formattedDate": DateFormat('dd MMM yyyy').format(DateTime.now()),
      };

      await DatabaseMethods().addTransaction(userId!, transactionInfo);

      amountController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Funds Added Successfully!"),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7E8F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
        title: Text("WALLET", style: AppWidget.headlinetextstyle(22.0)),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              margin: const EdgeInsets.only(top: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Balance Card with Icon
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20.0),
                    padding: const EdgeInsets.symmetric(
                      vertical: 20.0,
                      horizontal: 20.0,
                    ),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9EFFF),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            size: 40,
                            color: Color(0xFF3F8CFF),
                          ),
                        ),
                        const SizedBox(width: 25.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your Wallet",
                              style: AppWidget.normaltextstyle(16.0),
                            ),
                            const SizedBox(height: 5.0),
                            Text(
                              "\$${walletBalance.toStringAsFixed(2)}",
                              style: AppWidget.headlinetextstyle(26.0),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40.0),

                  // "Add Funds" Label
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Add Funds",
                      style: AppWidget.headlinetextstyle(18.0),
                    ),
                  ),
                  const SizedBox(height: 15.0),

                  // Input Field
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 5.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Enter Amount (e.g. 50)",
                        prefixIcon: Icon(
                          Icons.attach_money,
                          color: Colors.green,
                        ),
                        prefixIconConstraints: BoxConstraints(minWidth: 40),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30.0),

                  // "Add Funds Now" Button
                  GestureDetector(
                    onTap: _addFunds,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20.0),
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: const Color(0xFF000000), // Solid Black
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Add Funds Now",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40.0),

                  // "Recent Transactions" Label
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Recent Transactions",
                      style: AppWidget.headlinetextstyle(18.0),
                    ),
                  ),
                  const SizedBox(height: 15.0),

                  Expanded(
                    child: (userId == null)
                        ? const Center(child: Text("Loading transactions..."))
                        : StreamBuilder<QuerySnapshot>(
                            stream: DatabaseMethods().getTransactions(userId!),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              if (snapshot.data!.docs.isEmpty) {
                                return const Center(
                                  child: Text("No transactions yet"),
                                );
                              }

                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: snapshot.data!.docs.length,
                                itemBuilder: (context, index) {
                                  var ds = snapshot.data!.docs[index];
                                  return _buildTransactionItem(ds);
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

  Widget _buildTransactionItem(DocumentSnapshot ds) {
    // Parsing date
    String day = "00";
    String month = "xxx";
    if (ds['timestamp'] != null) {
      DateTime dt = (ds['timestamp'] as Timestamp).toDate();
      day = dt.day.toString().padLeft(2, '0');
      month = DateFormat('MMM').format(dt);
    }

    // Determine type for styling
    String type = (ds.data() as Map<String, dynamic>).containsKey('type')
        ? ds['type']
        : "Credit"; // Default to Credit for old data

    bool isCredit = type == "Credit";
    Color amountColor = isCredit ? Colors.green.shade700 : Colors.red;
    String sign = isCredit ? "+" : "-";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
      child: Row(
        children: [
          // Date Box
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  day,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  month,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),

          // Detail Box
          Expanded(
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        ds['note'] ?? "Transaction",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0,
                        ),
                      ),
                      Text(
                        isCredit ? "Wallet Funds" : "Payment",
                        style: const TextStyle(
                          fontSize: 12.0,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "$sign\$${ds['amount']}",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: amountColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
