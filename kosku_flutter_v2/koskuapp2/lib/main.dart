import 'package:flutter/material.dart';

import 'constants.dart';
import 'pages/login_page.dart';
import 'pages/main_shell.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthService.init();
  runApp(const KosKuApp());
}

class KosKuApp extends StatelessWidget {
  const KosKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Jika sesi login masih tersimpan, langsung ke aplikasi.
    final sudahLogin = AuthService.aktif.value != null;
    return MaterialApp(
      title: 'KosKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        scaffoldBackgroundColor: kLatar,
      ),
      home: sudahLogin ? const MainShell() : const LoginPage(),
    );
  }
}
