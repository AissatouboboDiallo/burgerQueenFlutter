import 'package:flutter/material.dart';

class Chauddevant extends StatefulWidget {
  const Chauddevant({super.key, required this.url , required this.title, required this.description});

  final String url;
  final String title;
  final String description;
  @override
  State<Chauddevant> createState() => _ChauddevantState();
}

class _ChauddevantState extends State<Chauddevant> {
  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        color: Theme.of(context).colorScheme.inversePrimary,
        width: 300,
        height: double.infinity,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(widget.url, fit:  BoxFit.cover, height: 200, width: double.infinity,) ,
          Text(widget.title, style: TextStyle(fontSize: 20, fontWeight:  FontWeight.w700),) ,
          Text(widget.description, style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic))
          
        ],
        ),
      ),
      );
  }
}
