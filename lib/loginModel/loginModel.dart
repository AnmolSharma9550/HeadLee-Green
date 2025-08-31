class LoginModel {
  final String? id;
  final String? name;
  final String? phoneNumber;
  final String? emailId;
  final String? address;
  final String? city;
  final String? pinCode;
  final String? password;
  final String? createdDate;
  final int? status;

  LoginModel({
    this.id,
    this.name,
    this.phoneNumber,
    this.emailId,
    this.address,
    this.city,
    this.pinCode,
    this.password,
    this.createdDate,
    this.status,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      phoneNumber: json['phone_number'] as String?,
      emailId: json['email_id'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      pinCode: json['pin_code'] as String?,
      password: json['password'] as String?,
      createdDate: json['created_date'] as String?,
      status: json['status'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone_number': phoneNumber,
    'email_id': emailId,
    'address': address,
    'city': city,
    'pin_code': pinCode,
    'password': password,
    'created_date': createdDate,
    'status': status,
  };
}
