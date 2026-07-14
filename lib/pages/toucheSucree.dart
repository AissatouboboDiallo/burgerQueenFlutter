import 'package:flutter/material.dart';
import 'package:projet_application1/pages/toucheSucreeCard.dart';

class Touchesucree extends StatelessWidget {
  const Touchesucree({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10, // espace horizontal entre les cartes
      runSpacing: 5, // espace vertical entre les lignes
      children: [
        Touchesucreecard(url: "assets/images/oreo-ice.jpg", title: "Glace Oreo"),
        Touchesucreecard(url: "assets/images/strawberry-waffle.jpg", title: "Crêpe fraise"),
        Touchesucreecard(url: "assets/images/donut.jpg", title: "Donut"),
        Touchesucreecard(url: "assets/images/cupcake.jpg", title: "Cupcake"),

      ],
    );
  }
}