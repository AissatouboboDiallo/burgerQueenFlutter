import 'package:flutter/material.dart';

class Touchesucreecard extends StatelessWidget {
  const Touchesucreecard({super.key, required this.url, required this.title});

  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.all(16),
      child: SizedBox(
        width: 150,
        height: 150,
        child: Stack(
          alignment: Alignment.center,
          children: [
          Image.asset(url, fit : BoxFit.cover ,height: 200, width: 200,),
          IntrinsicWidth(
            child: Container(
              height: 50,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white ,
                borderRadius: BorderRadius.circular(16)
              ),
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }
}
