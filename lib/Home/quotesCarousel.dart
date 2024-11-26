import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:generateur_mdp/model/quote.dart';

class QuotesCarousel extends StatefulWidget {
  @override
  _QuotesCarouselState createState() => _QuotesCarouselState();
}

class _QuotesCarouselState extends State<QuotesCarousel> {
  final QuoteDataProvider quoteDataProvider = QuoteDataProvider();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuotes();
  }

  // Charger les citations et mettre à jour l'état
  void loadQuotes() async {
    await quoteDataProvider.loadQuotes();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : CarouselSlider.builder(
            itemCount: quoteDataProvider.quotes.length,
            itemBuilder: (context, index, realIndex) {
              final quote = quoteDataProvider.quotes[index];
              return Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(quote.backgroundImage),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.5),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          quote.quote,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Text(
                          '- ${quote.author}',
                          style: TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 10),
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
              viewportFraction: 0.8,

              autoPlayAnimationDuration: Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              pauseAutoPlayOnTouch: true,
              height: 160.0,
            ),
          );
  }
}
