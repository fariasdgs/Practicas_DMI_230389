import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infraestructure/models/moviedb/movie_details.dart';
import 'package:cinemapedia/infraestructure/models/moviedb/movie_moviedb.dart';

class MovieMapper {
  static Movie tvToEntity(Map<String, dynamic> show) {
    String image(String? path) => path == null || path.isEmpty
        ? ''
        : 'https://image.tmdb.org/t/p/w500$path';

    return Movie(
      contentType: ContentType.series,
      adult: show['adult'] == true,
      backdropPath: image(show['backdrop_path'] ?? show['poster_path']),
      genreIds: [
        for (final genre in show['genres'] as List<dynamic>? ?? [])
          genre['name'] as String,
      ],
      id: show['id'] as int,
      originalLanguage: show['original_language'] as String? ?? '',
      originalTitle: show['original_name'] as String? ?? '',
      overview: show['overview'] as String? ?? '',
      popularity: (show['popularity'] as num?)?.toDouble() ?? 0,
      posterPath: image(show['poster_path']),
      releaseDate: DateTime.tryParse(show['first_air_date'] as String? ?? ''),
      title: show['name'] as String? ?? show['original_name'] as String? ?? '',
      video: false,
      voteAverage: (show['vote_average'] as num?)?.toDouble() ?? 0,
      voteCount: show['vote_count'] as int? ?? 0,
    );
  }

  static Movie movieDBToEntity(MovieMovieDB moviedb) => Movie(
    adult: moviedb.adult,
    backdropPath: (moviedb.backdropPath != '')
        ? 'https://image.tmdb.org/t/p/w500${moviedb.backdropPath}'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
    genreIds: moviedb.genreIds.map((e) => e.toString()).toList(),
    id: moviedb.id,
    originalLanguage: moviedb.originalLanguage,
    originalTitle: moviedb.originalTitle,
    overview: moviedb.overview,
    popularity: moviedb.popularity,
    posterPath: (moviedb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500${moviedb.posterPath}'
        : 'https://www.movienewz.com/img/films/poster-holder.jpg',
    releaseDate: moviedb.releaseDate,
    title: moviedb.title,
    video: moviedb.video,
    voteAverage: moviedb.voteAverage,
    voteCount: moviedb.voteCount,
  );

  static Movie movieDetailsToEntity(MovieDetails moviedb) => Movie(
    adult: moviedb.adult,
    backdropPath: (moviedb.backdropPath != '')
        ? 'https://image.tmdb.org/t/p/w500${moviedb.backdropPath}'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
    genreIds: moviedb.genres.map((e) => e.name).toList(),
    id: moviedb.id,
    originalLanguage: moviedb.originalLanguage,
    originalTitle: moviedb.originalTitle,
    overview: moviedb.overview,
    popularity: moviedb.popularity,
    posterPath: (moviedb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w500${moviedb.posterPath}'
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
    releaseDate: moviedb.releaseDate,
    title: moviedb.title,
    video: moviedb.video,
    voteAverage: moviedb.voteAverage,
    voteCount: moviedb.voteCount,
  );
}
