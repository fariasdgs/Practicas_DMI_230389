import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:cinemapedia/config/constants/movie_country.dart';

class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final MovieCountry country;
  final ContentType contentType;
  final List<Movie> initialMovies;
  final Future<List<Movie>> Function(String) searchMovies;
  int _revision = 0;
  String? _lastQuery;
  Future<List<Movie>>? _results;

  SearchMovieDelegate({
    this.country = MovieCountry.mexico,
    this.contentType = ContentType.movie,
    required this.initialMovies,
    required this.searchMovies,
  }) : super(searchFieldLabel: country.catalogText('search', contentType));

  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
  ];
  @override
  Widget buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, null),
    icon: const Icon(Icons.arrow_back),
  );
  @override
  Widget buildResults(BuildContext context) => _buildMovies(context);
  @override
  Widget buildSuggestions(BuildContext context) => _buildMovies(context);

  Widget _buildMovies(BuildContext context) {
    if (_lastQuery != query) {
      _lastQuery = query;
      final currentQuery = query;
      final revision = ++_revision;
      _results = currentQuery.trim().isEmpty
          ? Future.value(initialMovies)
          : Future<List<Movie>>.delayed(const Duration(milliseconds: 350), () {
              if (!context.mounted ||
                  revision != _revision ||
                  ModalRoute.of(context)?.isCurrent != true) {
                return <Movie>[];
              }
              return searchMovies(currentQuery);
            });
    }
    return FutureBuilder<List<Movie>>(
      future: _results,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        if (snapshot.hasError) {
          return Center(
            child: Text(country.catalogText('searchError', contentType)),
          );
        }
        final movies = snapshot.data ?? [];
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return ListTile(
              leading: Image.network(
                movie.posterPath,
                width: 45,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Icon(Icons.movie_outlined),
              ),
              title: Text(movie.title),
              subtitle: Text(
                movie.overview,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => close(context, movie),
            );
          },
        );
      },
    );
  }
}
