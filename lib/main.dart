import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pages/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCAxHUMzb5RGF8CPn7RsCIg4S8IS5OePbM",
      authDomain: "cantinho-pastel.firebaseapp.com",
      projectId: "cantinho-pastel",
      storageBucket: "cantinho-pastel.firebasestorage.app",
      messagingSenderId: "291811362632",
      appId: "1:291811362632:web:ade283001fea07e6b4157d",
    ),
  );

  runApp(const MeuAppTeste());
}

class MeuAppTeste extends StatelessWidget {
  const MeuAppTeste({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teste Cantinho do Pastel',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const HomePage(),
    );
  }
}
