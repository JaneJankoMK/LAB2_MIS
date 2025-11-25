import 'package:flutter/material.dart';
import '../models/Recept.dart';
import '../widgets/ReceptCard.dart';

class ReceptGrid extends StatelessWidget {
  final List<Recept> recept;

  const ReceptGrid({super.key, required this.recept});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 4,
        mainAxisSpacing:4,
      ),
      itemCount: recept.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return ReceptCard(recept: recept[index]);
      },
    );
  }
}