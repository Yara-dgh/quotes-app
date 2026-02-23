import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import "../models/quote.dart";
List<Quote> favorites = [];
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  void removeFromFavorites(Quote quote) {
    setState(() {
      favorites.remove(quote);
    });
  }@override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: theme.primaryColor,
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet 😢",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final quote = favorites[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: ListTile(
                    title: Text(
                      quote.text,
                      style: GoogleFonts.lora(fontSize: 18),
                    ),
                    subtitle: Text(
                      "- ${quote.author}",
                      style: GoogleFonts.montserrat(),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removeFromFavorites(quote),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
