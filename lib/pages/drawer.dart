import 'package:flutter/material.dart';

class DrawerUser extends StatefulWidget {
  const DrawerUser({super.key});

  @override
  State<DrawerUser> createState() => _DrawerUserState();
}

class _DrawerUserState extends State<DrawerUser> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
    child: Column(
    children: [

    // Partie profil utilisateur
    UserAccountsDrawerHeader(
    decoration: const BoxDecoration(
    color: Colors.pink,
    ),

    accountName: const Text(
    "Restaurant Burger Queen",
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    ),
    ),

    accountEmail: const Text(
    "burgerqueen@restaurant.com",
    ),

    currentAccountPicture: CircleAvatar(
    backgroundImage: AssetImage(
    "assets/images/profile.jpg",
    ),
    ),
    ),

    // Menu de la sidebar
    ListTile(
    leading: const Icon(Icons.person),
    onTap: () {
    Navigator.pop(context);
    // Aller vers la page profil
    },
    ),

    ListTile(
    leading: const Icon(Icons.shopping_bag),
    title: const Text("Mes burgers"),
    onTap: () {
    Navigator.pop(context);
    },
    ),

    ListTile(
    leading: const Icon(Icons.settings),
    title: const Text("Mes"),
    onTap: () {
    Navigator.pop(context);
    },
    ),


    const Spacer(),

    ListTile(
    leading: const Icon(Icons.logout),
    title: const Text("Déconnexion"),
    onTap: () {
    Navigator.pop(context);
    },
    ),
    ],
    ),
    ) ;
  }
}
