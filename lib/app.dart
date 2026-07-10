import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/network/api_client.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/farmer/dashboard/screens/farmer_home_screen.dart';

class AgriFlowApp extends StatelessWidget {
  const AgriFlowApp({super.key, this.authProvider});

  final AuthProvider? authProvider;

  @override
  Widget build(BuildContext context) {
    final provider =
        authProvider ??
        AuthProvider(
          AuthRepository(
            apiClient: ApiClient(),
            tokenStorage: const SecureTokenStorage(),
          ),
        );

    return ChangeNotifierProvider.value(
      value: provider,
      child: MaterialApp(
        title: 'AgriFlow',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff2e7d32)),
          useMaterial3: true,
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
          ),
        ),
        home: const _AuthGate(),
      ),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) => switch (auth.status) {
        AuthStatus.initial || AuthStatus.checking => const AuthSplashScreen(),
        AuthStatus.authenticated => const FarmerHomeScreen(),
        AuthStatus.unauthenticated => const LoginScreen(),
      },
    );
  }
}
