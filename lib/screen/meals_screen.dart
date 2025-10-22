import 'package:flutter/material.dart';
import 'package:meals_app/models/meal_model.dart';
import 'package:meals_app/screen/meal_detail_screen.dart';
import 'package:meals_app/widgets/meal_widget.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    this.titleCategory,
    required this.meals,
    required this.onToggleFavorite,
  });

  final String? titleCategory;
  final List<MealModel> meals;
  final void Function(MealModel meal) onToggleFavorite;

  void selecteMeal(BuildContext context, MealModel meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            MealDetailScreen(meal: meal, onToggleFavorite: onToggleFavorite),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Uh oh ... nothing here!'),
          const SizedBox(height: 16),
          Text(
            'Try selecting a different category!',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: .7),
            ),
          ),
        ],
      ),
    );

    if (meals.isNotEmpty) {
      content = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (ctx, index) {
          return MealWidget(
            meal: meals[index],
            onSelectMeal: (meal) {
              selecteMeal(context, meal);
            },
          );
        },
      );
    }

    if (titleCategory == null) {
      return content;
    }
    return Scaffold(
      appBar: AppBar(title: Text(titleCategory!)),
      body: content,
    );
  }
}
