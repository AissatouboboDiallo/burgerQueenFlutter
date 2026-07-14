import 'package:flutter/material.dart';

class Petitesoifcard extends StatelessWidget {
  const Petitesoifcard({super.key, required this.title, required this.image});

  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 300,
      margin: const EdgeInsets.all(8),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(image,height: 300, fit: BoxFit.cover,) ,
          
          Text(title, style: TextStyle( color: Colors.pink, fontWeight: FontWeight.bold , fontSize: 18))
        ],
      ),
    );
  }
}
