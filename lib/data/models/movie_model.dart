class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String releaseDate;
  final double rating;
  final List<int> genreIds;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.rating,
    required this.genreIds,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown Title',
      overview: json['overview'] ?? 'No description available.',
      posterPath: json['poster_path'] != null
          ? 'https://image.tmdb.org/t/p/w500${json['poster_path']}'
          : 'https://via.placeholder.com/500x750?text=No+Image',
      backdropPath: json['backdrop_path'] != null
          ? 'https://image.tmdb.org/t/p/w780${json['backdrop_path']}'
          : 'https://via.placeholder.com/780x440?text=No+Banner',
      releaseDate: json['release_date'] ?? 'N/A',
      rating: (json['vote_average'] as num).toDouble(),
      genreIds: List<int>.from(json['genre_ids'] ?? []),
    );
  }

  String get mainGenre {
    final Map<int, String> genreMap = {
      28: "Action",
      12: "Adventure",
      16: "Animation",
      35: "Comedy",
      80: "Crime",
      99: "Documentary",
      18: "Drama",
      27: "Horror",
      878: "Sci-Fi"
    };
    return genreIds.isNotEmpty ? (genreMap[genreIds[0]] ?? "Movie") : "Movie";
  }
}
