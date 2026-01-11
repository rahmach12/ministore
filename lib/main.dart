import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/addresses_provider.dart';
import 'pages/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Cela nous permet d'accéder au panier, aux commandes, au thème et aux adresses depuis n'importe où.
    return MultiProvider(
      providers: [
        // Chargement du gestionnaire de panier
        ChangeNotifierProvider(create: (_) => CartProvider()),
        // Chargement du gestionnaire de commandes
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        // Chargement du gestionnaire de thème (pour le mode sombre/clair)
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        // Chargement du gestionnaire d'adresses de livraison
        ChangeNotifierProvider(create: (_) => AddressesProvider()),
      ],
      // Consumer permet d'écouter les changements du ThemeProvider pour mettre à jour le thème en temps réel
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Urban Gear',
            debugShowCheckedModeBanner: false,
            // Utilisation du mode de thème actuel (Clair ou Sombre) défini dans le Provider
            themeMode: themeProvider.themeMode,
            // Configuration du thème Clair
            theme: ThemeData(
              primaryColor: const Color(
                  0xFFDF9780), // Notre couleur personnalisée Terracotta
              colorScheme:
                  ColorScheme.fromSeed(seedColor: const Color(0xFFDF9780)),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFDF9780),
                foregroundColor: Colors.white,
              ),
              useMaterial3: true,
            ),
            // Configuration du thème Sombre
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: const Color(0xFFDF9780),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFFDF9780),
                brightness: Brightness.dark,
              ),
              appBarTheme: AppBarTheme(
                backgroundColor: const Color(0xFFDF9780).withOpacity(0.8),
                foregroundColor: Colors.white,
              ),
              useMaterial3: true,
            ),
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
