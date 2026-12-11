import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/meal_api.dart';
void main() {
  test('Parse ingredients and block pork', () {
    final meal = Meal.fromJson({'idMeal':'1','strMeal':'Pork stew','strIngredient1':'Pork','strMeasure1':'500g'});
    expect(meal.ingredients, ['500g Pork']);
    expect(MealApi().isAllowed(meal), false);
  });
}
