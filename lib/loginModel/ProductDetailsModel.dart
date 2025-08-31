class Product {
  final String id;
  final String name;
  final String categoryId;
  final String price;
  final String discountPrice;
  final String productPhoto;
  final String createdDate;
  final String productDescription;
  final String imageTwo;
  final String imageThree;
  final String imageFour;
  final String gst;
  final String discountPercentage;
  final String size;
  final String hsn;
  final String shortDescription;
  final String ingredients;
  final String nutritionInfo;
  final String howToUse;
  final String selfLife;

  Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.discountPrice,
    required this.productPhoto,
    required this.createdDate,
    required this.productDescription,
    required this.imageTwo,
    required this.imageThree,
    required this.imageFour,
    required this.gst,
    required this.discountPercentage,
    required this.size,
    required this.hsn,
    required this.shortDescription,
    required this.ingredients,
    required this.nutritionInfo,
    required this.howToUse,
    required this.selfLife,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      categoryId: json['category_id'] as String,
      price: json['price'] as String,
      discountPrice: json['discount_price'] as String,
      productPhoto: json['product_photo'] as String,
      createdDate: json['created_date'] as String,
      productDescription: json['product_description'] as String,
      imageTwo: json['image_two'] as String,
      imageThree: json['image_three'] as String,
      imageFour: json['image_four'] as String,
      gst: json['gst'] as String,
      discountPercentage: json['discount_percentage'] as String,
      size: json['size'] as String,
      hsn: json['hsn'] as String,
      shortDescription: json['short_description'] as String,
      ingredients: json['Ingredients'] as String,
      nutritionInfo: json['nutration_info'] as String,
      howToUse: json['how_to_use'] as String,
      selfLife: json['self_life'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category_id': categoryId,
      'price': price,
      'discount_price': discountPrice,
      'product_photo': productPhoto,
      'created_date': createdDate,
      'product_description': productDescription,
      'image_two': imageTwo,
      'image_three': imageThree,
      'image_four': imageFour,
      'gst': gst,
      'discount_percentage': discountPercentage,
      'size': size,
      'hsn': hsn,
      'short_description': shortDescription,
      'Ingredients': ingredients,
      'nutration_info': nutritionInfo,
      'how_to_use': howToUse,
      'self_life': selfLife,
    };
  }
}