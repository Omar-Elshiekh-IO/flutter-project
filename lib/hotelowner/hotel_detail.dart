import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project/hotelowner/owner_home.dart';
import 'package:flutter_project/services/widget_support.dart';
import 'package:flutter_project/services/database.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key});

  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {
  bool isChecked = false;
  bool isChecked1 = false;
  bool isChecked2 = false;
  bool isChecked3 = false;
  bool isLoading = false;

  File? selectedImage;
  final ImagePicker _picker = ImagePicker();

  TextEditingController hotelnameController = TextEditingController();
  TextEditingController hotelchargesController = TextEditingController();
  TextEditingController hoteladdressController = TextEditingController();
  TextEditingController hoteldescController = TextEditingController();

  @override
  void dispose() {
    hotelnameController.dispose();
    hotelchargesController.dispose();
    hoteladdressController.dispose();
    hoteldescController.dispose();
    super.dispose();
  }

  Future getImage() async {
    var image = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      selectedImage = File(image!.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Container(
        margin: const EdgeInsets.only(top: 40.0),
        child: Column(
          children: [
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Hotel Details",
                  style: AppWidget.boldwhitetextstyle(26.0),
                ),
              ],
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
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OwnerHome(),
                        ),
                      ),
                    ),
                  ),
                ),


            const SizedBox(height: 20.0),

            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.0),
                    topRight: Radius.circular(30.0),
                  ),
                ),
                child: SingleChildScrollView(
                  // <-- Wrapped with scroll
                child: Column(
                  children: [
                    const SizedBox(height: 30.0),
                      selectedImage != null
                          ? Container(
                              height: 200,
                              width: 200,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.0),
                                child: Image.file(
                                  selectedImage!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : GestureDetector(
                              onTap: () {
                                getImage();
                              },
                              child: Center(
                      child: Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      width: 2.0,
                                      color: Colors.black,
                                    ),
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 50.0,
                          color: Colors.blue,
                                  ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20.0),

                      Text(
                        "Hotel name",
                        style: AppWidget.normaltextstyle(22.0),
                      ),

                    const SizedBox(height: 10.0),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                        child: TextField(
                          controller: hotelnameController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(12),
                          hintText: " Enter hotel name",
                        ),
                      ),
                    ),

                    //////////////////////////////////////////////////
                    const SizedBox(height: 20.0),

                      Text(
                        "Hotel Room Charges",
                        style: AppWidget.normaltextstyle(22.0),
                      ),

                    const SizedBox(height: 10.0),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                        child: TextField(
                          controller: hotelchargesController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(12),
                          hintText: " Enter hotel room charges",
                        ),
                      ),
                    ),
                      const SizedBox(height: 20.0),

                      Text(
                        "Hotel Address",
                        style: AppWidget.normaltextstyle(22.0),
                      ),

                      const SizedBox(height: 10.0),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:  TextField(
                          controller: hoteladdressController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(12),
                            hintText: " Enter hotel address",
                          ),
                        ),
                      ),
                    //////////////////////////////////////////////////
                    SizedBox(height: 20.0),
                      Text(
                        "What Services you want to offer",
                        style: AppWidget.normaltextstyle(22.0),
                      ),
                      SizedBox(height: 10.0),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                          ),
                          Icon(Icons.wifi, color: Colors.blue, size: 30.0),
                          SizedBox(width: 10.0),
                          Text("Wi-Fi", style: AppWidget.normaltextstyle(18.0)),
                        ],
                      ),
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                        children: [
                        Checkbox(
                          value: isChecked1,
                          onChanged: (bool? value) {
                            setState(() {
                              isChecked1 = value ?? false;
                            });
                          },
                        ),
                          Icon(Icons.tv, color: Colors.blue, size: 30.0),
                          SizedBox(width: 10.0),
                          Text("TV", style: AppWidget.normaltextstyle(18.0)),
                        ],
                      ),
                      SizedBox(height: 10.0),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: isChecked2,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked2 = value ?? false;
                              });
                            },
                          ),
                          Icon(Icons.kitchen, color: Colors.blue, size: 30.0),
                          SizedBox(width: 10.0),
                          Text(
                            "Kitchen",
                            style: AppWidget.normaltextstyle(18.0),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.0),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: isChecked3,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked3 = value ?? false;
                              });
                            },
                          ),
                          Icon(Icons.bathroom, color: Colors.blue, size: 30.0),
                          SizedBox(width: 10.0),
                          Text(
                            "Bathroom",
                            style: AppWidget.normaltextstyle(18.0),
                          ),
                        ],
                      ),

                      //////////////////////////////////////////////////
                      SizedBox(height: 20.0),
                      Text(
                        "Hotel Description",
                        style: AppWidget.normaltextstyle(22.0),
                      ),
                      SizedBox(height: 10.0),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:  TextField(
                          controller: hoteldescController,
                          maxLines: 6,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.all(12),
                            hintText: "Enter About Hotel",
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      Center(
                        child: GestureDetector(
                          onTap: isLoading ? null : () async {
                            // Validation
                            if (hotelnameController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please enter hotel name",
                                    style: TextStyle(fontSize: 18.0),
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            if (hotelchargesController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please enter hotel charges",
                                    style: TextStyle(fontSize: 18.0),
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            if (hoteladdressController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please enter hotel address",
                                    style: TextStyle(fontSize: 18.0),
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            setState(() {
                              isLoading = true;
                            });

                            try {
                              String addId = randomAlphaNumeric(10);
                              String imageUrl = "";
                              
                              // Upload image only if selected
                              if (selectedImage != null) {
                                Reference firebaseStorageRef = FirebaseStorage
                                    .instance
                                    .ref()
                                    .child("blogImage")
                                    .child(addId);
                                final UploadTask task =
                                    firebaseStorageRef.putFile(selectedImage!);
                                imageUrl = await (await task).ref.getDownloadURL();
                              }

                              Map<String, dynamic> addHotel = {
                                "HotelName": hotelnameController.text,
                                "HotelCharges": hotelchargesController.text,
                                "HotelAddress": hoteladdressController.text,
                                "HotelDesc": hoteldescController.text,
                                "Image": imageUrl,
                                "WiFi": isChecked ? "True" : "False",
                                "TV": isChecked1 ? "True" : "False",
                                "Kitchen": isChecked2 ? "True" : "False",
                                "Bathroom": isChecked3 ? "True" : "False",
                                "Id": addId
                              };
                              
                              await DatabaseMethods().addHotel(addHotel, addId);
                              
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Hotel Details has been Uploaded Successfully!",
                                      style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
                                    ),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const OwnerHome()),
                                );
                              }
                            } catch (e) {
                              setState(() {
                                isLoading = false;
                              });
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Error: ${e.toString()}",
                                      style: const TextStyle(fontSize: 18.0),
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            }
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width / 1.5,
                            height: 60,
                            decoration: BoxDecoration(
                              color: isLoading ? Colors.grey : Colors.blue,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      "Submit",
                                      style: AppWidget.boldwhitetextstyle(26.0),
                                    ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 30.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
