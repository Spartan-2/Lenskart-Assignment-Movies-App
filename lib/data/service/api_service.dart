import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class ApiService {
  final String _apiKey =
      "API KEY HERE(i am not using environment variable if u want to run put your api key here manually)";
  final String _baseUrl = "https://api.themoviedb.org/3";

  Future<List<Movie>> getPopularMovies(int page) async {
    final url =
        Uri.parse("$_baseUrl/movie/popular?api_key=$_apiKey&page=$page");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }

  Future<List<Movie>> searchMoviesRemote(String query) async {
    if (query.isEmpty) return [];
    final url = Uri.parse(
        "$_baseUrl/search/movie?api_key=$_apiKey&query=${Uri.encodeComponent(query)}");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((m) => Movie.fromJson(m)).toList();
    } else {
      return [];
    }
  }
}
