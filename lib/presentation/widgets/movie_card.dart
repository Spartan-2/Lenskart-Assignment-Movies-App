import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:movie_vault/presentation/screens/moie_details_screen.dart';
import 'package:movie_vault/provider/movie_provider.dart';
import 'package:provider/provider.dart';
import '../../data/models/movie_model.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieProvider>();
    final isFav = provider.isFavorite(movie.id);
    final isWatch = provider.isInWatchlist(movie.id);

    return InkWell(
      onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MovieDetailsScreen(movie: movie))),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    imageUrl: movie.posterPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    placeholder: (context, url) =>
                        Container(color: Colors.black26),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            Positioned(
              top: 5,
              right: 5,
              child: Column(
                children: [
                  _iconBtn(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      isFav ? Colors.red : Colors.white,
                      () => provider.toggleFavorite(movie)),
                  const SizedBox(height: 5),
                  _iconBtn(
                      isWatch ? Icons.bookmark : Icons.bookmark_border,
                      isWatch ? Colors.blue : Colors.white,
                      () => provider.toggleWatchlist(movie)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
          radius: 14,
          backgroundColor: Colors.black54,
          child: Icon(icon, color: color, size: 16)),
    );
  }
}
