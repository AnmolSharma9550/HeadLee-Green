class GetProductModel {
  String? id;
  String? name;
  String? categoryId;
  String? price;
  String? discountPrice;
  String? productPhoto;
  String? createdDate;
  String? productDescription;
  String? imageTwo;
  String? imageThree;
  String? imageFour;
  String? gst;
  String? discountPercentage;
  String? size;
  String? hsn;
  String? shortDescription;
  String? ingredients;
  String? nutrationInfo;
  String? howToUse;
  String? selfLife;
  String? videoLink;

  GetProductModel(
      {this.id,
        this.name,
        this.categoryId,
        this.price,
        this.discountPrice,
        this.productPhoto,
        this.createdDate,
        this.productDescription,
        this.imageTwo,
        this.imageThree,
        this.imageFour,
        this.gst,
        this.discountPercentage,
        this.size,
        this.hsn,
        this.shortDescription,
        this.ingredients,
        this.nutrationInfo,
        this.howToUse,
        this.selfLife,
        this.videoLink});

  GetProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    categoryId = json['category_id'];
    price = json['price'];
    discountPrice = json['discount_price'];
    productPhoto = json['product_photo'];
    createdDate = json['created_date'];
    productDescription = json['product_description'];
    imageTwo = json['image_two'];
    imageThree = json['image_three'];
    imageFour = json['image_four'];
    gst = json['gst'];
    discountPercentage = json['discount_percentage'];
    size = json['size'];
    hsn = json['hsn'];
    shortDescription = json['short_description'];
    ingredients = json['Ingredients'];
    nutrationInfo = json['nutration_info'];
    howToUse = json['how_to_use'];
    selfLife = json['self_life'];
    videoLink = json['video_link'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['category_id'] = this.categoryId;
    data['price'] = this.price;
    data['discount_price'] = this.discountPrice;
    data['product_photo'] = this.productPhoto;
    data['created_date'] = this.createdDate;
    data['product_description'] = this.productDescription;
    data['image_two'] = this.imageTwo;
    data['image_three'] = this.imageThree;
    data['image_four'] = this.imageFour;
    data['gst'] = this.gst;
    data['discount_percentage'] = this.discountPercentage;
    data['size'] = this.size;
    data['hsn'] = this.hsn;
    data['short_description'] = this.shortDescription;
    data['Ingredients'] = this.ingredients;
    data['nutration_info'] = this.nutrationInfo;
    data['how_to_use'] = this.howToUse;
    data['self_life'] = this.selfLife;
    data['video_link'] = this.videoLink;
    return data;
  }
}