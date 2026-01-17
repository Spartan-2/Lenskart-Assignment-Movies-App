import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/models/movie_model.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                    imageUrl: movie.backdropPath,
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover),
                const Positioned(
                    top: 40,
                    left: 15,
                    child: CircleAvatar(
                        backgroundColor: Colors.black45, child: BackButton())),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                          child: Text(movie.title,
                              style: const TextStyle(
                                  fontSize: 26, fontWeight: FontWeight.bold))),
                      _buildRating(movie.rating),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("Release: ${movie.releaseDate}  •  ${movie.mainGenre}",
                      style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                  const Text("Overview",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(movie.overview,
                      style: const TextStyle(
                          fontSize: 16, height: 1.5, color: Colors.white70)),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(15)),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text("Play Now"),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Movie is Playing"),
                                behavior: SnackBarBehavior.floating));
                      },
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRating(double rating) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
            width: 55,
            height: 55,
            child: CircularProgressIndicator(
                value: rating / 10,
                color: Colors.green,
                strokeWidth: 5,
                backgroundColor: Colors.white12)),
        Text("${(rating * 10).toInt()}%",
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
