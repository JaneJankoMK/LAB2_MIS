import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/Recept.dart';

class ApiService {
  Future<List<Recept>> loadRecipeList() async
  {
    List<Recept> recipeList = [];

    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );
    if (response.statusCode == 200)
    {
      final data = json.decode(response.body);

      if (data["categories"] != null)
      {
        final List categories = data["categories"];

        for (var item in categories)
        {
          recipeList.add(Recept.fromCategoryJson(item));
        }
      }
    }

    return recipeList;
  }

  Future<List<Recept>> searchRecipeByCategory(String name) async {
    List<Recept> mealsList = [];

    final response = await http.get
      (
      Uri.parse("https://www.themealdb.com/api/json/v1/1/filter.php?c=$name"),
      );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["meals"] != null) {
        for (var item in data["meals"]) {
          mealsList.add(Recept.fromMealJson(item));
        }
      }
    }
    return mealsList;
  }
  Future<Recept?> detailMeal(int id) async{
    final response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/lookup.php?i=${id}"),
    );
    if (response.statusCode == 200){
      final data = json.decode(response.body);
      if (data['meals'] != null){
        return Recept.detailMealJson(data["meals"][0]);
      }
    }
    return null;
  }
  Future<Recept?> randomRecipe() async{
    final response = await http.get(
      Uri.parse("https://www.themealdb.com/api/json/v1/1/random.php"),
    );
    if (response.statusCode == 200){
      final data = json.decode(response.body);
      if (data["meals"]!= null){
        return Recept.detailMealJson(data["meals"][0]);
      }
    }
    return null;
  }
}