import 'package:objectbox/objectbox.dart';

@Entity()
class StoredCredentialsEntity {
  @Id()
  int id = 0;

  String email;
  String password;

  StoredCredentialsEntity({
    required this.email,
    required this.password,
  });
}