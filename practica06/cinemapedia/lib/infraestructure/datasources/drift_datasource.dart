import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:drift/drift.dart' as drift;
import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

class DriftDatasource extends LocalStorageDatasource {
  final AppDatabase database;
  final ContentType contentType;

  DriftDatasource([
    AppDatabase? databaseToUse,
    this.contentType = ContentType.movie,
  ]) : database = databaseToUse ?? db;

  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    // Construir el query
    final query = database.select(database.favoriteMovies)
      ..where(
        (table) =>
            table.movieId.equals(movieId) &
            table.contentType.equals(contentType.name),
      );

    // Ejecutar el query
    final favoriteMovie = await query.getSingleOrNull();

    // Retornar el resultado
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({
    int limit = 10,
    int offset = 0,
  }) async {
    // Query
    final query = database.select(database.favoriteMovies)
      ..where((table) => table.contentType.equals(contentType.name))
      ..orderBy([(table) => drift.OrderingTerm.asc(table.movieId)])
      ..limit(limit, offset: offset);

    // Ejecutar el query
    final favoriteMovieRows = await query.get();

    final movies = favoriteMovieRows
        .map(
          (row) => Movie(
            contentType: contentType,
            adult: false,
            backdropPath: row.backdropPath,
            genreIds: const [],
            id: row.movieId,
            originalLanguage: '',
            originalTitle: row.originalTitle,
            overview: '',
            popularity: 0,
            posterPath: row.posterPath,
            releaseDate: null,
            title: row.title,
            video: false,
            voteAverage: row.voteAverage,
            voteCount: 0,
          ),
        )
        .toList();

    return movies;
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) =>
      database.transaction(() async {
        if (movie.contentType != contentType) {
          throw ArgumentError.value(movie.contentType, 'movie.contentType');
        }
        final isFavorite = await isFavoriteMovie(movie.id);

        if (isFavorite) {
          final deleteQuery = database.delete(database.favoriteMovies)
            ..where(
              (table) =>
                  table.movieId.equals(movie.id) &
                  table.contentType.equals(contentType.name),
            );

          await deleteQuery.go();
          return;
        }

        await database
            .into(database.favoriteMovies)
            .insert(
              FavoriteMoviesCompanion.insert(
                movieId: movie.id,
                contentType: drift.Value(contentType.name),
                backdropPath: movie.backdropPath,
                originalTitle: movie.originalTitle,
                posterPath: movie.posterPath,
                title: movie.title,
                voteAverage: drift.Value(movie.voteAverage),
              ),
            );
      });
}
