import 'dart:async';
import 'package:flutter/material.dart';
import '../data/models/movie_model.dart';
import '../data/service/api_service.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Movie> _movies = [];
  final List<Movie> _favorites = [];
  final List<Movie> _watchlist = [];

  bool _isLoading = false;
  int _currentPage = 1;
  String _lastQuery = "";
  Timer? _debounce;

  List<Movie> get movies => _movies;
  List<Movie> get favorites => _favorites;
  List<Movie> get watchlist => _watchlist;
  bool get isLoading => _isLoading;

  Future<void> fetchMovies({bool isLoadMore = false}) async {
    if (_isLoading) return;

    if (!isLoadMore) {
      _currentPage = 1;
      _movies = [];
      _lastQuery = "";
    }

    _isLoading = true;
    notifyListeners();

    try {
      final List<Movie> newMovies =
          await _apiService.getPopularMovies(_currentPage);
      if (newMovies.isNotEmpty) {
        _movies.addAll(newMovies);
        _currentPage++;
      }
    } catch (e) {
      debugPrint("Provider Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchMovies(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.isEmpty) {
        fetchMovies();
        return;
      }
      if (query == _lastQuery) return;

      _lastQuery = query;
      _isLoading = true;
      _movies = [];
      notifyListeners();

      try {
        _movies = await _apiService.searchMoviesRemote(query);
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  void toggleFavorite(Movie movie) {
    if (_favorites.any((m) => m.id == movie.id)) {
      _favorites.removeWhere((m) => m.id == movie.id);
    } else {
      _favorites.add(movie);
    }
    notifyListeners();
  }

  void toggleWatchlist(Movie movie) {
    if (_watchlist.any((m) => m.id == movie.id)) {
      _watchlist.removeWhere((m) => m.id == movie.id);
    } else {
      _watchlist.add(movie);
    }
    notifyListeners();
  }

  bool isFavorite(int id) => _favorites.any((m) => m.id == id);
  bool isInWatchlist(int id) => _watchlist.any((m) => m.id == id);

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
