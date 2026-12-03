import 'package:flutter_test/flutter_test.dart';

import 'package:cookbook/services/fake_meal_repository.dart';

void main() {
  test('Fake Repository returns sample data which is > 9 items', () async {
    final repository = FakeMealRepository();
    final meals = await repository.fetchMeals();
    expect(meals.length, greaterThan(9));
  });

  test(
      "Deleting a meal from repository automatically removes it from the list of favorites",
      () async {
    final repository = FakeMealRepository();
    final meals = await repository.fetchMeals();
    final mealToDelete = meals.first;

    await repository.setFavorite(mealToDelete.id, isFavorite: true);
    final favorites = await repository.fetchFavoriteIds();
    expect(favorites.contains(mealToDelete.id), true);
    await repository.deleteMeal(mealToDelete.id);
    final updatedMeals = await repository.fetchMeals();
    final updatedFavorites = await repository.fetchFavoriteIds();

    expect(updatedMeals.contains(mealToDelete), false);
    expect(updatedFavorites.contains(mealToDelete.id), false);
  });
}
