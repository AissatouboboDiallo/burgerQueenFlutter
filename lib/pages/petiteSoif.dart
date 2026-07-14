import 'package:flutter/material.dart';
import 'package:projet_application1/pages/petiteSoifCard.dart';

class Petitesoif extends StatelessWidget {
  const Petitesoif({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      color: Theme.of(context).colorScheme.inversePrimary,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Petitesoifcard(title: "Le classique", image: "assets/images/classic-cola.jpg") ,
          Petitesoifcard(title: "Eau gazeuse", image: "assets/images/sparkling.jpg"),
          Petitesoifcard(title: "A l'orange ", image: "assets/images/orange-soda.jpg") ,
           Petitesoifcard(title: "Strawberry ", image: "assets/images/strawberry-soda.jpg") ,


        ] ,
      ),
    );
  }
}