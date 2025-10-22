import 'package:flutter/material.dart';
import 'package:meals_app/models/meal_model.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.onToggleFavorite,
  });

  final MealModel meal;
  final void Function(MealModel meal) onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode
        ? Theme.of(context).colorScheme.onSurface.withAlpha(150)
        : Colors.black.withValues(alpha: .7);

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            onPressed: () => onToggleFavorite(meal),
            icon: const Icon(Icons.star),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            meal.imageUrl,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 14),
          Text(
            'Ingredients',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(color: textColor),
          ),
          const SizedBox(height: 14),
          for (final ele in meal.ingredients)
            Text(
              textAlign: TextAlign.left,
              ele,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: textColor),
            ),
          const SizedBox(height: 24),
          Text(
            'Steps',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(color: textColor),
          ),
          const SizedBox(height: 14),
          for (final ele in meal.steps)
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(
                textAlign: TextAlign.left,
                ele,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: textColor),
              ),
            ),
        ],
      ),
    );
  }
}
