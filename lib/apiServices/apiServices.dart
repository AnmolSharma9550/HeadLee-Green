import 'dart:convert';

import 'package:headlee_green/loginModel/SignUpModel.dart';
import 'package:http/http.dart' as http;

import '../loginModel/AddressModel.dart';
import '../loginModel/GetProductModel.dart';
import '../loginModel/ProductDetailsModel.dart';
import '../loginModel/loginModel.dart';

class ApiServices {
  static const String baseUrl = 'https://headleegreen.com/apis';

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<LoginModel?> login(String phoneNumber, String password) async {
    //
    final url = Uri.parse('$baseUrl/login.php');
    print('Requesting URL: $url');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'phone_number': phoneNumber,
        'password': password,
      },
    );

    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    final responseData = jsonDecode(response.body);
    print('Response Data: $responseData');

    return LoginModel.fromJson(responseData);
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<SignupResponse> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/signup.php');
    print('Requesting URL: $url');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'name': name,
          'email_id': email,
          'phone': phone,
          'password': password,
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('Response Data: $responseData');
        return SignupResponse.fromJson(responseData);
      } else {
        throw Exception('Failed to sign up: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<AddressModel?> address(
      String id,
      String hno,
      String street,
      String landmark,
      String district,
      String postal_code,
      String phone) async {
    final url = Uri.parse('$baseUrl/insert_user_address.php');
    print('Requesting URL: $url');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'user_id': id,
          'hno': hno,
          'street': street,
          'landmark': landmark,
          'district': district,
          'postal_code': postal_code,
          'phone': phone,
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('Response Data: $responseData');

        return AddressModel.fromJson(responseData);
      } else {
        throw Exception('Failed to login: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // Future<GetAddressModel> getAddress(String user_id) async {
  //   final Url = Uri.parse('$baseUrl/get_user_address.php');
  //
  //   final response = await http.post(
  //     Url,
  //     headers: {
  //       'Content-Type': 'application/x-www-form-urlencoded',
  //     },
  //     body: {
  //       'user_id': user_id,
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final responseData = jsonDecode(response.body);
  //     return GetAddressModel.fromJson(responseData);
  //   } else {
  //     throw Exception('Failed to login: ${response.reasonPhrase}');
  //   }
  // }

  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<List<GetProductModel>?> getProduct() async {
    final url = Uri.parse('$baseUrl/get_products.php');
    final response = await http.post(url);

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      // Ensure `responseData` is a list and map it to a list of `GetProductModel`
      if (responseData is List) {
        return responseData
            .map((product) => GetProductModel.fromJson(product))
            .toList();
      }
      return null; // Handle unexpected API responses
    }
    return null; // Return null if the request fails
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<Product> fetchProductDetails(String id) async {

    final url = Uri.parse('$baseUrl/get_product_details.php');
    print('Requesting URL: $url');

    final response = await http.post(
      url,
      body: {
        'id': id,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Product.fromJson(data);
    } else {
      throw Exception('Failed to load product details');
    }
  }
}
