import 'package:agriflow/features/auth/models/auth_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses Laravel authentication response', () {
    final response = AuthResponse.fromJson({
      'data': {
        'token': 'secret-token',
        'user': {
          'id': 7,
          'name': 'Ana Farmer',
          'email': 'ana@example.com',
          'phone_number': null,
          'role': 'farmer',
        },
      },
    });

    expect(response.token, 'secret-token');
    expect(response.user.id, 7);
    expect(response.user.role, 'farmer');
  });
}
