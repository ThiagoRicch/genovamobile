import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'screens/login.dart';
import 'screens/register.dart';
import 'screens/home.dart';
import 'screens/chat.dart';
import 'screens/abrir_chamado.dart';
import 'screens/historico_chamados.dart';
import 'screens/fale_conosco.dart';
import 'screens/profile.dart';
import 'screens/denuncias.dart';
import 'utils/theme.dart';
import 'dart:async';

class SecureStorage extends GotrueAsyncStorage {
  final FlutterSecureStorage storage;

  const SecureStorage(this.storage);

  @override
  Future<String?> getItem({required String key}) async {
    return await storage.read(key: key);
  }

  @override
  Future<void> setItem({required String key, required String value}) async {
    await storage.write(key: key, value: value);
  }

  @override
  Future<void> removeItem({required String key}) async {
    await storage.delete(key: key);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const storage = FlutterSecureStorage();

  await Supabase.initialize(
    url: 'https://iwiorzjughvsvvfjdodw.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Iml3aW9yemp1Z2h2c3Z2Zmpkb2R3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTY3NTkwNTMsImV4cCI6MjA3MjMzNTA1M30.bOgpdIs0W6S9ZvGt-l0Lj0CIwBpaO4eIaPRUF75FK-U',
    authOptions: FlutterAuthClientOptions(
      pkceAsyncStorage: SecureStorage(storage),
      authFlowType: AuthFlowType.pkce,
    ),
  );

  runApp(const GenovaApp());
}

class GenovaApp extends StatefulWidget {
  const GenovaApp({super.key});

  @override
  _GenovaAppState createState() => _GenovaAppState();
}

class _GenovaAppState extends State<GenovaApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Genova IA',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? darkTheme : lightTheme,
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        final userId = Supabase.instance.client.auth.currentUser?.id ?? '';

        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/register':
            return MaterialPageRoute(builder: (_) => const RegisterScreen());
          case '/home':
            return MaterialPageRoute(
                builder: (_) => HomeScreen(
                      toggleTheme: toggleTheme,
                      isDarkMode: isDarkMode,
                      userId: userId,
                    ));
          case '/chat':
            return MaterialPageRoute(builder: (_) => ChatScreen(userId: userId));
          case '/abrir_chamado':
            return MaterialPageRoute(
                builder: (_) => AbrirChamadoScreen(userId: userId));
          case '/historico_chamados':
            return MaterialPageRoute(builder: (_) => const HistoricoChamadosScreen());
          case '/fale_conosco':
            return MaterialPageRoute(
                builder: (_) => FaleConoscoScreen(userId: userId));
          case '/profile':
            return MaterialPageRoute(builder: (_) => ProfileScreen(userId: userId));
          case '/denuncias':
            return MaterialPageRoute(
                builder: (_) => DenunciasScreen(userId: userId));
          default:
            return null;
        }
      },
    );
  }
}
