import 'package:flutter/material.dart';

class Herossection extends StatelessWidget {
  const Herossection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
              Text("En ce moment", style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 18)) ,
              Center(
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    height: 400,
                    child: Stack(
                      children: [
                        Image.asset("assets/images/layer-burger.jpg", fit: BoxFit.cover,) ,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [                            
                            Text('une petite faim ?', style: TextStyle(color: Colors.white),) ,
                            Spacer() ,
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                              margin: const EdgeInsets.fromLTRB(30, 0, 0, 0),
                              color: Colors.pink,
                              child: Text('Venez personnaliser votre Burger', style: TextStyle(color: Colors.black, fontStyle: FontStyle.normal),),
                            )
                          ],
                        )
                          
                      ],
                    ),
                  ),
                ),
              )
      ],
    );
  }
}