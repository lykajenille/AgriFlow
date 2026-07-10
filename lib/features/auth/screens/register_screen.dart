import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fields = <String, TextEditingController>{
    for (final name in [
      'name',
      'email',
      'password',
      'password_confirmation',
      'phone_number',
      'first_name',
      'last_name',
      'contact_number',
      'barangay',
      'municipality',
      'province',
    ])
      name: TextEditingController(),
  };
  bool _busy = false;

  @override
  void dispose() {
    for (final controller in _fields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final payload = <String, dynamic>{};
    for (final entry in _fields.entries) {
      final value = entry.value.text.trim();
      if (value.isNotEmpty) payload[entry.key] = value;
    }
    final auth = context.read<AuthProvider>();
    final success = await auth.register(payload);
    if (!mounted) return;
    setState(() => _busy = false);
    if (success) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else if (auth.message != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(auth.message!)));
    }
  }

  Widget _field(
    String key,
    String label, {
    bool required = false,
    bool password = false,
    TextInputType? type,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: _fields[key],
        obscureText: password,
        keyboardType: type,
        decoration: InputDecoration(labelText: required ? '$label *' : label),
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return '$label is required.';
          }
          if (key == 'email' && value != null && !value.contains('@')) {
            return 'Enter a valid email address.';
          }
          if (key == 'password' && value != null && value.length < 8) {
            return 'Use at least 8 characters.';
          }
          if (key == 'password_confirmation' &&
              value != _fields['password']!.text) {
            return 'Passwords do not match.';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Create Farmer Account')),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Required account details',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _field('name', 'Full name', required: true),
                  _field(
                    'email',
                    'Email',
                    required: true,
                    type: TextInputType.emailAddress,
                  ),
                  _field(
                    'password',
                    'Password',
                    required: true,
                    password: true,
                  ),
                  _field(
                    'password_confirmation',
                    'Confirm password',
                    required: true,
                    password: true,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Farmer profile (optional)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _field(
                    'phone_number',
                    'Phone number',
                    type: TextInputType.phone,
                  ),
                  _field('first_name', 'First name'),
                  _field('last_name', 'Last name'),
                  _field(
                    'contact_number',
                    'Contact number',
                    type: TextInputType.phone,
                  ),
                  _field('barangay', 'Barangay'),
                  _field('municipality', 'Municipality'),
                  _field('province', 'Province'),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _busy ? null : _submit,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: _busy
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Register'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
