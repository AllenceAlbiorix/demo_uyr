class ContactUsRequestModel {
  final String first_name;
  final String last_name;
  final String email;
  final String phone_number;
  final String message;

  ContactUsRequestModel({
    required this.first_name,
    required this.last_name,
    required this.email,
    required this.phone_number,
    required this.message,
  });

  Map<String, dynamic> toJson() => {
        'firstName': first_name,
        'lastName': last_name,
        'email': email,
        'phone': phone_number,
        'message': message
      };
}
