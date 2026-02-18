class editProfileRequestModel {
  final String first_name;
  final String last_name;
  final String email;
  final String phone_number;
  final String country_code;
  final String country_iso_code;

  editProfileRequestModel({
    required this.first_name,
    required this.last_name,
    required this.email,
    required this.phone_number,
    required this.country_code,
    required this.country_iso_code,
  });

  Map<String, dynamic> toJson() => {
    'first_name': first_name,
    'last_name': last_name,
    'email': email,
    'phone_number': phone_number,
    'country_code': country_code,
    'country_iso_code': country_iso_code,
  };
}
