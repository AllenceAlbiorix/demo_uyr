import 'package:objectbox/objectbox.dart';

@Entity()
class GetUserDetailResponseEntity {
  @Id()
  int id = 0;
  int? parentId;
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  int? age;
  String? dob;
  int? gender;
  int? roleType;
  String? profilePhoto;
  int? status;
  int? isDeleted;
  int? isblocked;
  String? resetPasswordKey;
  int? verifyEmailSend;
  String? verificationToken;
  String? otp;
  String? otpExpiredAt;
  String? otpToken;
  int? otpVerified;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? title;
  String? userId;
  String? referenceCode;
  String? fullAddress;
  String? address;
  String? address2;
  String? area;
  String? city;
  String? country;
  String? state;
  String? zipCode;
  String? longitude;
  String? latitude;
  String? longOrg;
  int? roleid;
  String? doctor; // serialized as String if it's complex
  String? profilePhotoUrl;

  /// ✅ Newly added
  String? countryCode;     // "+1345"
  String? countryIsoCode;  // "KY"

  /// Token field from SignIn
  String? token;

  /// One-to-many relationship with RoleEntity
  @Backlink('userDetail')
  final role = ToMany<RoleEntity>();
}

@Entity()
class RoleEntity {
  @Id()
  int id = 0;

  String? title;
  int? status;
  String? createdAt;
  String? updatedAt;
  final userDetail = ToOne<GetUserDetailResponseEntity>();
  final pivot = ToOne<PivotEntity>();
}

@Entity()
class PivotEntity {
  @Id()
  int id = 0;

  int? userId;
  int? roleId;
}