class AppValidations {
  static const String firstNameRequired = 'Enter your first name';
  static const String lastNameRequired = 'Enter your last name';
  static const String fullNameRequire = 'Enter your full name';
  static const String emailRequired = 'Enter a valid email address';
  static const String phoneRequired = 'Enter your phone number';
  static const String EnterValidPhoneNo = 'Please enter a valid phone number';
  static const String refCodeRequired = 'Enter your Ref Code';
  static const String dobRequired = 'Select Date';
  static const String messageRequired = 'Please Enter Your Message';
  static const String ageRequired = 'Enter your age';
  static const String selectAddress = 'Please Select Your Address';
  static const String Address = 'Enter Your Address';
  static const String city = 'Enter Your City';
  static const String country = 'Enter Your Country';
  static const String state = 'Enter Your State';
  static const String zipcode = 'Enter Your Zip Code';
  static const String w3wAddress = 'Enter w3w Address';
  static const String selectPatient = 'Please select a patient';
  static const String selectSpecialist = 'Select Type of Specialist';
  static const String selectBookingType = 'Please select a booking type';
  static const String selectVisitType = 'Please select a visit type';
  static const String selectMedicalRecommendation = 'Please select an option';
  static const String enterMedicalReason = 'Please enter a medical reason';
  static const String selectMedicalHistoryCondition =
      'Please select at least one condition';

  static const String passwordInvalid =
      'Password must be at least 8 characters,\ninclude uppercase, lowercase, number, and special character.';
  static const String passwordMismatch = 'Passwords do not match';
  static const String passwordEmpty = 'Please enter a password';

  static final RegExp emailRegex =
  RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  static final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[#?!@$%^&*-]()).{8,}$');
  static final textRegx = RegExp('[a-zA-Z]');
  static final numberRegExp = RegExp(r'[0-9]');
}
