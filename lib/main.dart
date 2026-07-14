import 'package:flutter/material.dart';
import 'package:projet_application1/pages/ChaudDevant.dart';
import 'package:projet_application1/pages/accompagnement.dart';
import 'package:projet_application1/pages/herosSection.dart';
import 'package:projet_application1/pages/petiteSoif.dart';
import 'package:projet_application1/pages/toucheSucree.dart';
import 'package:projet_application1/pages/loginPage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,

  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Burger Queen',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const MyHomePage(title: 'Burger Queen'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title, style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 20),),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
              );
            },
            icon:Icon(Icons.person_2_rounded),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(100),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                margin: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                child: Container(
                  width: 380,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.map),
                          Text("Mon restaurant le plus proche", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15),),
                          Spacer(),
                          Text("4km")
                        ],
                      ) ,
                      SizedBox(height: 5,),
                      Card(
                        color: Colors.pink,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.touch_app,color: Colors.white,) ,
                              SizedBox(width: 1,),
                              Text("Commander", style: TextStyle(color: Colors.white),)
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
      body: SafeArea(
        child: ListView(
            children: [
              Herossection(),
              Text("Chaud devant", style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 18)),
              Text("Le meilleur de nos burgers à portée de clic", style: TextStyle(fontSize: 15),),
              SizedBox(
                height: 300,
                child: ListView(
                  padding: const EdgeInsets.all(10),
                  scrollDirection: Axis.horizontal,
                    children: [
                      Chauddevant(url: "assets/images/twins.jpg", title: "Twins", description: "Les burgers jumeaux qui font la paire"),
                      Chauddevant(url: "assets/images/big-queen.jpg", title: "Big Queen", description: "Les burgers jumeaux qui font la paire"),
                      Chauddevant(url: "assets/images/cheese.jpg", title: "Cheese", description: "Les burgers jumeaux qui font la paire"),
                      Chauddevant(url: "assets/images/prince.jpg", title: "Prince", description: "Les burgers jumeaux qui font la paire"),
                    ],
                ),
              ),
              Text("Les accompagnement", style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 18)),
              Accompagnement() ,
              Text("Une petite soif ? ", style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 18)),
              Petitesoif() ,
              Text("La touche sucrée pour finir en beauté", style: TextStyle( color: Colors.brown, fontWeight: FontWeight.bold , fontSize: 18)),
              Touchesucree(),
            ],
          
        ),
      ),
    );
  }
}
