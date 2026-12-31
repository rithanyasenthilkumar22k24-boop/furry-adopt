import 'package:material_ui/material_ui.dart';

import '../models/dog.dart';
import '../routes/app_routes.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = sampleDogs.where((d) => d.isFavorite).toList();

    final body = favorites.isEmpty
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border_rounded, size: 64, color: theme.colorScheme.primary),
                  const SizedBox(height: 12),
                  Text(
                    'No favorites yet',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tap the heart icon on any dog to save them here.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed(AppRoutes.explore),
                    icon: const Icon(Icons.explore_rounded),
                    label: const Text('Explore Dogs'),
                  ),
                ],
              ),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final dog = favorites[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: dog.accentColor,
                    child: const Icon(Icons.pets_rounded, color: Colors.white),
                  ),
                  title: Text(dog.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${dog.breed} • ${dog.location}'),
                ),
              );
            },
          );

    if (showAppBar) {
      return Scaffold(
        appBar: AppBar(title: const Text('Favorites')),
        body: body,
      );
    }
    return SafeArea(child: body);
  }
}
