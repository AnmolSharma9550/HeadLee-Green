class GetAddressModel {
  String? id;
  String? userId;
  String? hno;
  String? street;
  String? landmark;
  String? district;
  String? postalCode;
  String? phone;

  GetAddressModel(
      {this.id,
        this.userId,
        this.hno,
        this.street,
        this.landmark,
        this.district,
        this.postalCode,
        this.phone});

  GetAddressModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    hno = json['hno'];
    street = json['street'];
    landmark = json['landmark'];
    district = json['district'];
    postalCode = json['postal_code'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['hno'] = this.hno;
    data['street'] = this.street;
    data['landmark'] = this.landmark;
    data['district'] = this.district;
    data['postal_code'] = this.postalCode;
    data['phone'] = this.phone;
    return data;
  }
}