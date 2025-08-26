import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';
import 'add_edit_recipe_screen.dart';

/// Displays a grid list of recipes using a reusable [RecipeCard].
/// Demonstrates Provider with ChangeNotifier + Consumer widgets.
class RecipeListScreen extends StatelessWidget {
  static const routeName = '/recipes';
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        actions: [
          IconButton(
            tooltip: 'Tips',
            icon: const Icon(Icons.tips_and_updates_outlined),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const _TipsDialog(),
              );
            },
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<RecipeProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (provider.items.isEmpty) {
              return const Center(child: Text('No recipes yet. Add one!'));
            }
            // For live-coding, switch between ListView and GridView here.
            return RefreshIndicator(
              onRefresh: provider.initialize,
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.80,
                ),
                itemCount: provider.items.length,
                itemBuilder: (context, index) {
                  final recipe = provider.items[index];
                  return RecipeCard(recipe: recipe);
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Add'),
        onPressed: () => Navigator.of(context).pushNamed(AddEditRecipeScreen.routeName),
      ),
    );
  }
}

class _TipsDialog extends StatelessWidget {
  const _TipsDialog();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tips & Tricks'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• Alternatives to Provider: riverpod, flutter_bloc'),
          SizedBox(height: 6),
          Text('• For animations, explore LottieFiles (lottie package)'),
          SizedBox(height: 6),
          Text('• Use cached_network_image for efficient image loading'),
          SizedBox(height: 6),
          Text('• Separate widgets into small, reusable components'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        )
      ],
    );
  }
}
