import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/category_model.dart';
import 'package:meals_app/models/meal_model.dart';
import 'package:meals_app/screen/meals_screen.dart';
import 'package:meals_app/widgets/category_grid_widget.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key, required this.ontoggleFavorite, required this.availableMeals});

  final void Function(MealModel meal) ontoggleFavorite;
  final List<MealModel> availableMeals;

  void _selectCategory(BuildContext context, CategoryModel category) {
    List<MealModel> meals = availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealsScreen(
          titleCategory: category.title,
          meals: meals,
          onToggleFavorite: ontoggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      padding: const EdgeInsets.all(25),
      children: [
        for (var category in availableCategories)
          CategoryGridWidget(
            category: category,
            onSelectCategory: (id) {
              _selectCategory(context, category);
            },
          ),
      ],
    );
  }
}
