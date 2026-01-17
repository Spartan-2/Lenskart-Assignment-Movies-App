import 'package:flutter/material.dart';
import 'package:movie_vault/presentation/widgets/movie_card.dart';
import 'package:movie_vault/provider/movie_provider.dart';
import 'package:provider/provider.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final watchlist = context.watch<MovieProvider>().watchlist;

    return Scaffold(
      appBar: AppBar(title: const Text("📝 My Watchlist")),
      body: watchlist.isEmpty
          ? _buildEmptyState()
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: watchlist.length,
              itemBuilder: (context, index) =>
                  MovieCard(movie: watchlist[index]),
            ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_border, size: 60, color: Colors.grey),
          Text("Your watchlist is empty", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
