import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/recipe_provider.dart';
import 'screens/login_screen.dart';
import 'screens/recipe_list_screen.dart';
import 'screens/recipe_detail_screen.dart';
import 'screens/add_edit_recipe_screen.dart';

void main() {
  runApp(const RecipeDiscoveryApp());
}

class RecipeDiscoveryApp extends StatelessWidget {
  const RecipeDiscoveryApp({super.key});

  // Root of the app: we provide app-wide state using MultiProvider
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RecipeProvider()..initialize()),
      ],
      child: MaterialApp(
        title: 'Recipe Discovery',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        // Auth-gated navigation: switch between Login and Home based on state
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            if (auth.isLoggedIn) {
              return const RecipeListScreen();
            }
            return const LoginScreen();
          },
        ),
        routes: {
          RecipeListScreen.routeName: (_) => const RecipeListScreen(),
          RecipeDetailScreen.routeName: (_) => const RecipeDetailScreen(),
          AddEditRecipeScreen.routeName: (_) => const AddEditRecipeScreen(),
          LoginScreen.routeName: (_) => const LoginScreen(),
        },
      ),
    );
  }
}
