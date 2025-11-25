import 'package:flutter/material.dart';

import '../models/Recept.dart';

class MealCard extends StatelessWidget {
  final Recept meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/detail", arguments: meal);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.black26, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Text(meal.name, style: TextStyle(fontSize: 20)),
              Divider(),
              Expanded(child: Image.network(meal.img)),
            ],
          ),
        ),
      ),
    );
  }
}