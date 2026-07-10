import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/storage/token_storage.dart';
import '../models/auth_response.dart';
import '../models/auth_user.dart';

class AuthRepository {
  AuthRepository({
    required ApiClient apiClient,
    required TokenStorage tokenStorage,
  }) : _api = apiClient,
       _tokens = tokenStorage;

  final ApiClient _api;
  final TokenStorage _tokens;

  Future<AuthUser?> restoreSession() async {
    final token = await _tokens.read();
    if (token == null || token.isEmpty) {
      return null;
    }
    try {
      final response = await _api.get('/user', token: token);
      final user = AuthUser.fromJson(response['data'] as Map<String, dynamic>);
      await _requireFarmer(user);
      return user;
    } on ApiException catch (error) {
      if (error.statusCode == 401 || error.statusCode == 403) {
        await _tokens.clear();
      }
      rethrow;
    }
  }

  Future<AuthUser> login({required String email, required String password}) =>
      _authenticate('/auth/login', {
        'email': email.trim(),
        'password': password,
        'device_name': 'Flutter App',
      });

  Future<AuthUser> register(Map<String, dynamic> fields) => _authenticate(
    '/auth/register',
    {...fields, 'device_name': 'Flutter App'},
  );

  Future<AuthUser> _authenticate(String path, Map<String, dynamic> body) async {
    final auth = AuthResponse.fromJson(await _api.post(path, body: body));
    await _requireFarmer(auth.user);
    await _tokens.write(auth.token);
    return auth.user;
  }

  Future<void> _requireFarmer(AuthUser user) async {
    if (user.role == 'farmer') {
      return;
    }
    await _tokens.clear();
    throw const ApiException(
      'Admin mobile view is not available in this version.',
      statusCode: 403,
    );
  }

  Future<void> logout() async {
    final token = await _tokens.read();
    try {
      if (token != null) {
        await _api.post('/auth/logout', token: token);
      }
    } finally {
      await _tokens.clear();
    }
  }
}
