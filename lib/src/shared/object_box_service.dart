import 'package:flutter/cupertino.dart';
import 'package:uyr_doctor/objectbox.g.dart';
import 'package:uyr_doctor/src/core/utils/password_encrypt.dart';
import 'package:uyr_doctor/src/features/auth/signin/domain/models/signIn_response_model.dart';
import 'package:uyr_doctor/src/shared/domain/models/get_user_detail_response_entity.dart';
import 'package:uyr_doctor/src/shared/domain/models/stored_credentials_entity.dart';

class ObjectBoxService {
  final Store store;
  final Box<TokenEntity> tokenBox;
  final Box<EnvEntity> envBox;
  final Box<GetUserDetailResponseEntity> userBox;
  final Box<StoredCredentialsEntity> credentialsBox;
  late final Stream<String?> phoneStream;

  ObjectBoxService._(this.store)
      : tokenBox = store.box<TokenEntity>(),
        envBox = store.box<EnvEntity>(),
        credentialsBox = store.box<StoredCredentialsEntity>(),
        userBox = store.box<GetUserDetailResponseEntity>();

  static Future<ObjectBoxService> create() async {
    final store = await openStore();
    return ObjectBoxService._(store);
  }

  ///Stream that emits whenever the phone number changes
  Stream<GetUserDetailResponseEntity?> watchPhoneNumber() {
    final query = userBox.query();
    return query.watch(triggerImmediately: true).map((q) {
      final users = q.find();
      return users.first;
    }).distinct();
  }

  // Token Methods
  void saveToken(String token) {
    tokenBox.removeAll(); // remove old token if needed
    tokenBox.put(TokenEntity(token: token));
  }

  void saveEnvUrl(String envurl) {
    envBox.removeAll(); // remove old token if needed
    envBox.put(EnvEntity(env_url: envurl));
  }

  String? getToken() {
    final all = tokenBox.getAll();
    return all.isNotEmpty ? all.first.token : null;
  }

  String? getEnvUrl() {
    final all = envBox.getAll();
    return all.isNotEmpty ? all.first.env_url : null;
  }

  Future<void> saveUser(GetUserDetailResponseEntity userEntity) async {
    try {
      await userBox
          .removeAllAsync(); // Optional: if only 1 user is stored at a time
      await userBox.putAsync(userEntity);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  GetUserDetailResponseEntity? getUser() {
    final all = userBox.getAll();
    return all.isNotEmpty ? all.first : null;
  }

  // Credential Methods
  void saveCredentials(String email, String password) {
    credentialsBox.removeAll();
    debugPrint('📝 Saving credentials for email: $email');
    debugPrint('Original password: $password'); // <-- Add this
    final encryptedPassword = PasswordEncrypt.encryptPassword(password);
    debugPrint(
        'Encrypted password (Base64): $encryptedPassword'); // <-- Add this
    credentialsBox.put(StoredCredentialsEntity(
      email: email,
      password: encryptedPassword,
    ));
    debugPrint('Credentials saved successfully (encrypted)');
  }

  StoredCredentialsEntity? getStoredCredentials() {
    final all = credentialsBox.getAll();
    if (all.isEmpty) {
      debugPrint('No stored credentials found');
      return null;
    }

    final creds = all.first;
    debugPrint('Retrieving stored email: ${creds.email}');
    debugPrint(
        'Retrieving stored encrypted password from ObjectBox: ${creds.password}'); // <-- Add this

    final decryptedPassword = PasswordEncrypt.decryptPassword(creds.password);
    debugPrint(
        'Retrieved and decrypted password for email: ${decryptedPassword}');

    return StoredCredentialsEntity(
        email: creds.email, password: decryptedPassword);
  }

  void clearStoredCredentials() {
    credentialsBox.removeAll();
  }

  // Clear all data except stored credentials
  Future<void> clearAll() async {
    userBox.removeAll();
    tokenBox.removeAll();
    envBox.removeAll();
    // Keep credentialsBox data for persistent login
  }
}
