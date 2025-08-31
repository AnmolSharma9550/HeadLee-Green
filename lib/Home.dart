import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:headlee_green/Get_Product_Details.dart';
import 'package:headlee_green/showAddress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apiServices/apiServices.dart';
import 'loginModel/GetProductModel.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String name = "";
  final ApiServices apiService = ApiServices();
  List<GetProductModel> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getName();
    fetchProducts();
  }

  Future<void> getName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String fetchedName = prefs.getString('name') ?? 'Username';

    setState(() {
      name = fetchedName;
    });
  }

  Future<void> fetchProducts() async {
    final fetchedProducts = await apiService.getProduct();

    setState(() {
      products = fetchedProducts ?? [];
      isLoading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: AppBar(
        backgroundColor: const Color(0xffffffff),
        elevation: 0,
        title: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo.jpeg',
                    height: 65,
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Welcome',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        name,
                        style: const TextStyle(
                          color: Color(0xff11a35a),
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShowAddress()),
                  );
                },
                icon: const Icon(
                  Icons.shopping_cart,
                  color: Color(0xff11a35a),
                ),
              )
            ],
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.blue,))
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(
                height: 50,
                child: TextField(
                  decoration: InputDecoration(
                    fillColor: const Color(0xfff4f4f4),
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.search,
                        color: Color(0xff11a35a),
                      ),
                    ),
                    hintText: 'Search Products...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    contentPadding: const EdgeInsets.all(10),
                  ),
                ),
              ),
            ),
            CarouselSlider(
              items: List.generate(
                4,
                    (index) => ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: Image.asset(
                    'assets/images/slider.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              options: CarouselOptions(
                height: 170,
                autoPlay: true,
                enlargeCenterPage: true,
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                'Best Selling Products',
                style: TextStyle(
                  color: Color(0xff11a35a),
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ),
            products.isEmpty
                ? const Center(child: Text('No products available'))
                : GridView.builder(
              itemCount: products.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              itemBuilder: (BuildContext context, int index) {
                return _productItem(products[index]);
              },
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productItem(GetProductModel product) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> GetProductDetails()));
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(
                'https://headleegreen.com/assets/images/products/${product.productPhoto}',
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            Text(
              product.name ?? 'Product Name',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '₹${product.price ?? 0}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // Handle Add to Cart
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                backgroundColor: Color(0xff11a35a),
              ),
              child: const Text('Add to Cart', style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
      ),
    );
  }
}
