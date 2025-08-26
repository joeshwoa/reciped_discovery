# Recipe Discovery (Flutter + Provider)

A clean, lecture-friendly Flutter app demonstrating Provider state management, modular architecture, mock services, and simple navigation.

## Quick Start

1) Install dependencies

```bash
flutter pub get
```

2) Run the app

```bash
flutter run
```

- Login with any credentials (mock auth).
- Add recipes and toggle favorites. Everything is in-memory.

## Tech Stack

- Flutter (Material 3)
- Provider (state management)
- http (API call demo; service is mocked)
- url_launcher (open external links)
- cached_network_image (image caching)

## Project Structure

- `lib/main.dart` — App root, `MultiProvider`, routes, and auth-gated navigation.
- `lib/models/recipe.dart` — `Recipe` model.
- `lib/services/recipe_service.dart` — Mock API + in-memory storage.
- `lib/providers/auth_provider.dart` — Mock authentication state.
- `lib/providers/recipe_provider.dart` — Recipes state, actions (fetch, add, favorite).
- `lib/widgets/recipe_card.dart` — Reusable UI card with favorite button.
- `lib/screens/login_screen.dart` — Mock login, includes link to Provider on pub.dev.
- `lib/screens/recipe_list_screen.dart` — Grid of recipes with add button and tips dialog.
- `lib/screens/recipe_detail_screen.dart` — Full details + ingredients list.
- `lib/screens/add_edit_recipe_screen.dart` — Form to add a new recipe.

## Features Covered

- Provider basics: `ChangeNotifierProvider`, `Consumer`, `context.read/watch`.
- Navigation with routes and passing arguments.
- Stateful interactions (favorite toggle) reflecting Provider updates.
- Forms and validation (add recipe flow).
- Mocking service calls and demonstrating how `http` would be used.
- Using `cached_network_image` for efficient image loading.
- Opening external links with `url_launcher`.

## Live-Coding Suggestions

1) Start with `main.dart`:
- Show `MultiProvider`, `AuthProvider`, `RecipeProvider`.
- Explain auth-gated `home` using `Consumer<AuthProvider>`.

2) Build the Model + Service:
- `Recipe` in `lib/models/recipe.dart`.
- `RecipeService` with mocked data and delays.

3) Wire up Provider:
- `RecipeProvider.initialize()` to load data.
- Add `toggleFavorite()` and explain immutable updates via `copyWith`.

4) Create the UI incrementally:
- `RecipeListScreen` using `Consumer<RecipeProvider>`.
- Start a basic `RecipeCard` (title + image), then live-code the favorite button.
- Add `RecipeDetailScreen` and pass the `id` via `Navigator.pushNamed`.
- Add the `AddEditRecipeScreen` form and connect to `RecipeProvider.addRecipe()`.

5) Tips & extras:
- Show the Tips dialog in `RecipeListScreen`.
- Mention alternatives: `riverpod`, `flutter_bloc`.
- Mention animations with `lottie` and LottieFiles.

## Notes

- No database or real backend; state is in-memory for clarity.
- Keep code changes small and focused for the audience.
- Encourage hot reload to see Provider-driven UI updates instantly.
