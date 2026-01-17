import 'package:flutter/material.dart';
import 'package:movie_vault/presentation/widgets/movie_card.dart';
import 'package:movie_vault/provider/movie_provider.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Provider.of<MovieProvider>(context).favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("❤️ My Favourites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites added yet!"))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.7),
              itemCount: favorites.length,
              itemBuilder: (context, index) =>
                  MovieCard(movie: favorites[index]),
            ),
    );
  }
}
