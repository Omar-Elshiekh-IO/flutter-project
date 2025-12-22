import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future addUserInfoTo(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(userInfoMap);
  }

  Future addHotel(Map<String, dynamic> hotelinfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("Hotel")
        .doc(id)
        .set(hotelinfoMap);
  }

  Stream<QuerySnapshot> getallHotels() {
    return FirebaseFirestore.instance.collection("Hotel").snapshots();
  }

  Future updateAmount(String id, String amount) async {
    return await FirebaseFirestore.instance.collection("users").doc(id).update({
      "Wallet": amount,
    });
  }

  Future addTransaction(String id, Map<String, dynamic> transactionInfo) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("transactions")
        .add(transactionInfo);
  }

  Stream<QuerySnapshot> getTransactions(String id) {
    return FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("transactions")
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future addBooking(String id, Map<String, dynamic> bookingInfo) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Bookings")
        .add(bookingInfo);
  }

  Stream<QuerySnapshot> getUserBookings(String id) {
    return FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .collection("Bookings")
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
