import 'dart:convert';
import 'package:flutter/services.dart';

class Quote {
  final String quote;
  final String author;
  final String backgroundImage;

  Quote({required this.quote, required this.author, required this.backgroundImage});

  // Méthode de conversion JSON vers l'objet Quote
  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      quote: json['quote'],
      author: json['author'],
      backgroundImage: json['background_image'],
    );
  }
}

class QuoteDataProvider {
  List<Quote> quotes = [];

  // Méthode pour charger les citations depuis le fichier JSON
  Future<void> loadQuotes() async {
    final String response = await rootBundle.loadString('assets/quotes.json');
    final List<dynamic> data = json.decode(response);
    quotes = data.map((item) => Quote.fromJson(item)).toList();
  }
}
