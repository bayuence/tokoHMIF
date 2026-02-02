import 'package:flutter/material.dart';
import 'package:hmif_merch/views/halaman_auth.dart';
import 'package:hmif_merch/views/halaman_utama.dart';
import 'package:hmif_merch/controller/auth_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  checkUser().then((bool isLoggedIn) {
    runApp(MyApp(startHome: isLoggedIn));
  });
}

Future<bool> checkUser() async {
  return await AuthController.isLoggedIn();
}

class MyApp extends StatelessWidget {
  final bool startHome;
  const MyApp({super.key, required this.startHome});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HMIF Merchandise',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: startHome ? const HalamanUtama() : const HalamanLogin(),
    );
  }
}
