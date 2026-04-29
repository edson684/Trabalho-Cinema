// lib/main.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/favorites_repository.dart';
import 'data/repositories/movie_repository.dart';
import 'data/services/tmdb_service.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/movie_provider.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/main_shell.dart';

// ⚠️  Certifique-se de executar:
//     flutterfire configure
// para gerar o arquivo firebase_options.dart antes de rodar o app.
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    // Descomente a linha abaixo após executar o flutterfire configure:
    // options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CineApp());
}

class CineApp extends StatelessWidget {
  const CineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Repositories
        Provider(create: (_) => TmdbService()),
        Provider(create: (c) => MovieRepository(c.read<TmdbService>())),
        Provider(create: (_) => AuthRepository(FirebaseAuth.instance)),
        Provider(create: (_) => FavoritesRepository()),

        // Providers
        ChangeNotifierProvider(
          create: (c) => AuthProvider(c.read<AuthRepository>()),
        ),
        ChangeNotifierProvider(
          create: (c) => MovieProvider(c.read<MovieRepository>()),
        ),
        ChangeNotifierProvider(
          create: (c) => FavoritesProvider(c.read<FavoritesRepository>()),
        ),
      ],
      child: MaterialApp(
        title: 'CineApp',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const _AuthGate(),
      ),
    );
  }
}

/// Redireciona automaticamente entre Login e o app principal
/// com base no estado de autenticação do Firebase.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) return const MainShell();
        return const LoginScreen();
      },
    );
  }
}
