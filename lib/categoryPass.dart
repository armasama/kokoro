import 'package:flutter/material.dart';

import 'package:generateur_mdp/categoryPassW/banqueFin/addBanq.dart';
import 'package:generateur_mdp/categoryPassW/ecom/addEcom.dart';

import 'package:generateur_mdp/categoryPassW/emails/addEmail.dart';
import 'package:generateur_mdp/categoryPassW/reseauxSociaux/addReseau.dart';
import 'package:generateur_mdp/categoryPassW/streami/addStream.dart';




final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));
class HomeGenerator extends StatelessWidget {
  final List<Category> categories = [
    Category(
      title: 'Emails',
      icon: Icons.email,
      color: Colors.blue,
      navigateTo: AddEmailPage(),
    ),
    Category(
      title: 'Réseaux sociaux',
      icon: Icons.people,
      color: Colors.purple,
      navigateTo: AddReseauPage(),
    ),
    Category(
      title: 'Banque et finance',
      icon: Icons.account_balance,
      color: Colors.green,
      navigateTo: AddBanPage(),
    ),
    Category(
      title: 'E-commerce',
      icon: Icons.shopping_cart,
      color: Colors.orange,
      navigateTo: AddEcomPage(),
    ),
    Category(
      title: 'Services de streaming',
      icon: Icons.tv,
      color: Colors.red,
      navigateTo: AddSPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: colorScheme.primary,

      appBar: AppBar(
        title: Text('Catégories de mots de passe'),
        leading:IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)) ,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Deux cartes par ligne
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 2, // Aspect ratio des cartes
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => category.navigateTo!),
                );
              },
              child: Card(
                color: category.color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category.icon, size: 40, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      textAlign: TextAlign.center,
                      category.title!,
                      style: TextStyle(

                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Category {
  final String? title;
  final IconData? icon;
  final Color? color;
  final Widget? navigateTo;

  Category({
     this.title,
    this.icon,
     this.color,
    this.navigateTo,
  });
}

