import 'package:flutter/material.dart';
import 'package:movie_vault/provider/movie_provider.dart';
import 'package:provider/provider.dart';

import '../widgets/movie_card.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<MovieProvider>().fetchMovies());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent * 0.9) {
        context.read<MovieProvider>().fetchMovies(isLoadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movies"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => provider.searchMovies(v),
                  decoration: InputDecoration(
                    hintText: "Search TMDB Movies...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none),
                  ),
                ),
              ),
              _buildCategoryList(),
            ],
          ),
        ),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildCategoryList() {
    final cats = ["Popular", "Action", "Drama", "Sci-Fi", "Horror"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ActionChip(
            label: Text(cats[i]),
            onPressed: () {},
            backgroundColor: Colors.redAccent.withOpacity(0.1),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(MovieProvider provider) {
    if (provider.isLoading && provider.movies.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.movies.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 60, color: Colors.grey),
            const Text("No movies found."),
            TextButton(
                onPressed: () => provider.fetchMovies(),
                child: const Text("Reset"))
          ],
        ),
      );
    }

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: () => provider.fetchMovies(),
          child: GridView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: provider.movies.length,
            itemBuilder: (context, index) =>
                MovieCard(movie: provider.movies[index]),
          ),
        ),
        if (provider.isLoading)
          const Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(child: CircularProgressIndicator())),
      ],
    );
  }
}
