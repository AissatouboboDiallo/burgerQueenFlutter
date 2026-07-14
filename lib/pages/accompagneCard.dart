import 'package:flutter/material.dart';

class Accompagnecard extends StatelessWidget {
  const Accompagnecard({super.key, required this.image, required this.title});

  final String image;

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          CircleAvatar(backgroundImage: AssetImage(image) , radius: 50),
          Spacer() ,
          Text(title,  style: TextStyle( color: Colors.pink, fontWeight: FontWeight.bold , fontSize: 18)),
        ],
      ),
    );
  }
}
