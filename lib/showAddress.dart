import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'Addresss.dart';

class ShowAddress extends StatefulWidget {
  const ShowAddress({super.key});

  @override
  State<ShowAddress> createState() => _ShowAddressState();
}

class _ShowAddressState extends State<ShowAddress> {
  late String id;
  List<Map<String, dynamic>> addresses = [];
  final String apiUrl = 'https://headleegreen.com/apis/get_user_address.php';

  @override
  void initState() {
    super.initState();
    _getAddress();
  }

  Future<void> _getAddress() async {
    try {

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        id = prefs.getString('user_id')!;
      });

      final url = Uri.parse(apiUrl);
      final response = await http.post(url, body: {'user_id': id});

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          addresses = List<Map<String, dynamic>>.from(data);
        });
      } else {
        // Handle server errors
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      // Handle network or JSON errors
      print("Exception: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Address"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: addresses.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
              itemCount: addresses.length,
              itemBuilder: (BuildContext context, int index) {
                final address = addresses[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ListTile(
                    leading: Checkbox(
                      value: false, // Update based on selection logic
                      onChanged: (bool? value) {
                        setState(() {
                          // Implement selection toggle logic if needed
                        });
                      },
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              // address['hno'] ?? "No Name",
                              '${address['hno']},${address['street']},${address['district']}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            // SizedBox(width: 5),
                            // Text(
                            //   address['street'] ?? "No Name",
                            //
                            //   style: const TextStyle(
                            //       fontWeight: FontWeight.bold, fontSize: 16),
                            // ),
                            // SizedBox(width: 5),
                            //
                            // Text(
                            //   address['district'] ?? "No Name",
                            //
                            //   style: const TextStyle(
                            //       fontWeight: FontWeight.bold, fontSize: 16),
                            // )
                          ],
                        ),
                        Text(
                          "Landmark: ${address['landmark'] ?? 'N/A'}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "Postal Code: ${address['postal_code'] ?? 'N/A'}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "Phone: ${address['phone'] ?? 'N/A'}",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SaveAddressScreen(),
                ),
              );
            },
            child: const Text(
              '+ Add New Address',
              style: TextStyle(
                  color: Color(0xff11a35a),
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
