import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apiServices/apiServices.dart';
import 'loginModel/AddressModel.dart';

class SaveAddressScreen extends StatefulWidget {
  @override
  _SaveAddressScreenState createState() => _SaveAddressScreenState();
}

class _SaveAddressScreenState extends State<SaveAddressScreen> {
  var errorMessage = '';
  final TextEditingController _hnoController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _landmarkController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final ApiServices apiService = ApiServices();
  late final String id;

  void validation() {
    String hno = _hnoController.text;
    String street = _streetController.text;
    String landmark = _landmarkController.text;
    String district = _districtController.text;
    String postal_code = _postalCodeController.text;
    String phone = _phoneController.text;
    address(hno, street, landmark, district, postal_code, phone);
  }

  @override
  void initState() {
    super.initState();
    loadUserId();
  }

  Future<void> loadUserId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      id = prefs.getString('user_id')!;
    });
  }

  void address(String hno, String street, String landmark, String district,
      String postal_code, String phone) async {
    String hno = _hnoController.text;
    String street = _streetController.text;
    String landmark = _landmarkController.text;
    String district = _districtController.text;
    String postal_code = _postalCodeController.text;
    String phone = _phoneController.text;

    AddressModel? user = await apiService.address(
        id, hno, street, landmark, district, postal_code, phone);
    if (user?.status == 200) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(user!.message.toString())));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(user!.message.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Save Address'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _hnoController,
                decoration: InputDecoration(labelText: 'House Number'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _streetController,
                decoration: InputDecoration(labelText: 'Street'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _landmarkController,
                decoration: InputDecoration(labelText: 'Landmark'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _districtController,
                decoration: InputDecoration(labelText: 'District'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _postalCodeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Postal Code'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: 'Phone'),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      validation();
                    },
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                        backgroundColor: Color(0xff11a35a),
                        minimumSize: Size(180, 50)),
                    child: Text(
                      'Save Address',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
