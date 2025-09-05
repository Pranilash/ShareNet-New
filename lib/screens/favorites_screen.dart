import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Example favorites data
    final favorites = [
      {
        'title': 'Bicycle',
        'subtitle': 'Shared by John',
        'image': 'assets/item_bicycle.png',
      },
      {
        'title': 'Book',
        'subtitle': 'Shared by Sarah',
        'image': 'assets/item_book.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites'), centerTitle: true),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: constraints.maxWidth < 600 ? 2 : 4,
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final fav = favorites[index];
              return Card(
                elevation: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Image.asset(
                        fav['image']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(Icons.favorite, size: 48, color: theme.colorScheme.primary),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(fav['title']!, style: theme.textTheme.titleMedium),
                    Text(fav['subtitle']!, style: theme.textTheme.bodySmall),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
