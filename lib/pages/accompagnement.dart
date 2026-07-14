import 'package:flutter/material.dart';
import 'package:projet_application1/pages/accompagneCard.dart';


class Accompagnement extends StatelessWidget {
  const Accompagnement({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
     margin: const EdgeInsets.all(16),
     color:Color.fromARGB(255, 249, 245, 247),
     elevation: 8,
     child: Container(
      width: 450,
      height:500 ,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
            Accompagnecard(image: "assets/images/fries.jpg", title: "Frites classique") ,
            Divider(height: 2,),
             Accompagnecard(image: "assets/images/patate-douce.jpg", title: "Frites de patate douce") ,
             Divider(height: 2,),
              Accompagnecard(image: "assets/images/poutine.jpg", title: "Poutine") ,
              Divider(height: 2,),
               Accompagnecard(image: "assets/images/potatoes.jpg", title: "Potatoes") ,
        ],
      ),
     ),
    );
  }
}