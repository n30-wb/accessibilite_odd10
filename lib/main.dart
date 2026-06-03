import 'package:flutter/material.dart';
import 'screens/liste_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/formulaire_screen.dart'; // Importation du formulaire officiel
import 'models/lieu.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Accessibilité ODD 10',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          primary: Colors.indigo,
          secondary: Colors.teal,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 2,
        ),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const ListeScreen(),
        '/formulaire': (context) => const FormulaireScreen(), // Connecté au vrai formulaire
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final lieuArgument = settings.arguments as Lieu;
          return MaterialPageRoute(
            builder: (context) => DetailScreen(lieu: lieuArgument),
          );
        }
        return null;
      },
    );
  }
}