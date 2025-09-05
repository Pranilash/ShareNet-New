import 'package:flutter/material.dart';

class QuickActionsWidget extends StatelessWidget {
  const QuickActionsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _QuickActionButton(icon: Icons.add, label: 'List Item', onTap: () {
          // TODO: Navigate to item listing
        }),
        _QuickActionButton(icon: Icons.search, label: 'Search', onTap: () {
          // TODO: Open search/filter
        }),
        _QuickActionButton(icon: Icons.favorite, label: 'Favorites', onTap: () {
          Navigator.pushNamed(context, '/favorites');
        }),
        _QuickActionButton(icon: Icons.settings, label: 'Settings', onTap: () {
          Navigator.pushNamed(context, '/settings');
        }),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
            child: Icon(icon, color: theme.colorScheme.primary),
          ),
          SizedBox(height: 4),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
