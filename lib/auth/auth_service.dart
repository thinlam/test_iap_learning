import '../secure_storage/secure_storage_service.dart';

class AuthService {
  // giả lập login
  Future<void> login() async {
    await SecureStorageService.write(
      SecureStorageService.keyToken,
      'token_abc_123',
    );
  }

  // giả lập mua premium
  Future<void> buyPremium() async {
    await SecureStorageService.write(SecureStorageService.keyPremium, 'true');
  }

  // logout
  Future<void> logout() async {
    await SecureStorageService.delete(SecureStorageService.keyToken);
    await SecureStorageService.delete(SecureStorageService.keyPremium);
  }
}
