import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/infraestructure/models/moviedb/movie_details.dart';
import 'package:dio/dio.dart';
import 'package:cinemapedia/config/constants/movie_country.dart';

import 'package:cinemapedia/config/constants/enviroment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';

import 'package:cinemapedia/infraestructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infraestructure/models/moviedb/moviedb_response.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/entities/movie_trailer.dart';

class MoviedbDatasource extends MoviesDatasource {
  final MovieCountry country;
  final Dio dio;
  final ContentType contentType;
  bool get _showsSeries => contentType == ContentType.series;

  MoviedbDatasource({
    this.country = MovieCountry.mexico,
    this.contentType = ContentType.movie,
    Dio? client,
  }) : dio = client ?? Dio() {
    dio.options.baseUrl = 'https://api.themoviedb.org/3';
    dio.options.connectTimeout = const Duration(seconds: 15);
    dio.options.receiveTimeout = const Duration(seconds: 15);
    dio.options.queryParameters = {
      'api_key': Environment.theMovieDbKey,
      'language': country.language,
      'region': country.code,
    };
  }

  @override
  Future<List<MovieTrailer>> getVideos(String movieId) async {
    Future<List<MovieTrailer>> fetchVideos(String language) async {
      final response = await dio.get(
        '${ContentType.tmdbDetailPath(movieId)}/videos',
        queryParameters: {'language': language},
      );
      final videos =
          List<Map<String, dynamic>>.from(response.data['results'] ?? [])
              .where(
                (video) =>
                    video['site'] == 'YouTube' &&
                    RegExp(r'^[A-Za-z0-9_-]{11}$')
                        .hasMatch(video['key'] as String? ?? ''),
              )
              .toList();
      videos.sort((a, b) {
        final official = (b['official'] == true ? 1 : 0).compareTo(
          a['official'] == true ? 1 : 0,
        );
        if (official != 0) return official;
        final first =
            DateTime.tryParse(a['published_at'] as String? ?? '') ??
            DateTime(1970);
        final second =
            DateTime.tryParse(b['published_at'] as String? ?? '') ??
            DateTime(1970);
        return second.compareTo(first);
      });
      final seen = <String>{};
      return [
        for (final video in videos)
          if (seen.add(video['key'] as String))
            MovieTrailer(
              videoId: video['key'],
              title: video['name'] as String? ?? '',
              language:
                  video['iso_639_1'] as String? ?? language.split('-').first,
              isTrailer: video['type'] == 'Trailer',
            ),
      ];
    }

    final local = await fetchVideos(country.language);
    if (country.languageCode == 'en' || local.any((video) => video.isTrailer)) {
      return local;
    }
    final english = await fetchVideos('en-US');
    final seen = local.map((video) => video.videoId).toSet();
    return [...local, ...english.where((video) => seen.add(video.videoId))];
  }

  // Certifications are country-specific; never substitute another country's rating.
  @override
  Future<String?> getCertification(String movieId) async {
    final path = ContentType.tmdbDetailPath(movieId);
    if (ContentType.typeOf(movieId) == ContentType.series) {
      final response = await dio.get('$path/content_ratings');
      for (final item in response.data['results'] as List<dynamic>? ?? []) {
        if (item['iso_3166_1'] == country.code) {
          final rating = (item['rating'] as String? ?? '').trim();
          if (rating.isNotEmpty) return rating;
        }
      }
      return null;
    }
    final response = await dio.get('$path/release_dates');
    final results = response.data['results'] as List<dynamic>? ?? [];
    for (final result in results) {
      if (result['iso_3166_1'] != country.code) continue;
      final releases = List<Map<String, dynamic>>.from(
        result['release_dates'] ?? [],
      );
      const preference = [3, 2, 4, 5, 6, 1];
      int priority(dynamic type) {
        final index = preference.indexOf(type);
        return index < 0 ? preference.length : index;
      }

      releases.sort(
        (a, b) => priority(a['type']).compareTo(priority(b['type'])),
      );
      for (final release in releases) {
        final certification = (release['certification'] as String? ?? '')
            .trim();
        if (certification.isNotEmpty) return certification;
      }
    }
    return null;
  }

  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);

    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath.isNotEmpty)
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  Future<List<Movie>> _getMovies(
    String path, {
    Map<String, dynamic> query = const {},
  }) async {
    final response = await dio.get<Map<String, dynamic>>(
      path,
      queryParameters: query,
    );
    final localized = response.data!;
    final results = localized['results'] as List<dynamic>;
    if (country.languageCode != 'en' && results.any(_hasMissingOverview)) {
      try {
        final english = await dio.get<Map<String, dynamic>>(
          path,
          queryParameters: {...query, 'language': 'en-US'},
        );
        final overviews = {
          for (final item in english.data!['results'] as List<dynamic>)
            item['id']: item['overview'],
        };
        for (final item in results.where(_hasMissingOverview)) {
          item['overview'] = overviews[item['id']] ?? '';
        }
      } on DioException {
        // Keep the regional results available if the fallback request fails.
      }
    }
    if (path.split('/').contains('tv')) {
      return results
          .cast<Map<String, dynamic>>()
          .where((item) => (item['poster_path'] as String? ?? '').isNotEmpty)
          .map(MovieMapper.tvToEntity)
          .toList();
    }
    return _jsonToMovies(localized);
  }

  bool _hasMissingOverview(dynamic item) =>
      (item['overview'] as String? ?? '').trim().isEmpty;

  @override
  Future<List<Movie>> getMoviesByCountry({int page = 1}) async {
    return _getMovies(
      '/discover/${contentType.tmdbPath}',
      query: {
        'page': page,
        'with_origin_country': country.code,
        'sort_by': 'popularity.desc',
        'include_adult': false,
        if (!_showsSeries) 'include_video': false,
      },
    );
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    return _getMovies(
      _showsSeries ? '/tv/on_the_air' : '/movie/now_playing',
      query: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    return _getMovies(
      '/${contentType.tmdbPath}/popular',
      query: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    return _getMovies(
      '/${contentType.tmdbPath}/top_rated',
      query: {'page': page},
    );
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    if (!_showsSeries) {
      return _getMovies('/movie/upcoming', query: {'page': page});
    }
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    return _getMovies(
      '/discover/tv',
      query: {
        'page': page,
        'first_air_date.gte': tomorrow.toIso8601String().split('T').first,
        'sort_by': 'first_air_date.asc',
        'include_adult': false,
      },
    );
  }

  @override
  Future<List<Movie>> getSimilarMovies(String movieId) async {
    return _getMovies('${ContentType.tmdbDetailPath(movieId)}/similar');
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final path = ContentType.tmdbDetailPath(id);
    final response = await dio.get<Map<String, dynamic>>(path);
    final localized = response.data!;
    if (country.languageCode != 'en' && _hasMissingOverview(localized)) {
      try {
        final english = await dio.get<Map<String, dynamic>>(
          path,
          queryParameters: {'language': 'en-US'},
        );
        localized['overview'] = english.data?['overview'] ?? '';
      } on DioException {
        // A missing translation should not prevent opening a movie.
      }
    }
    if (ContentType.typeOf(id) == ContentType.series) {
      return MovieMapper.tvToEntity(localized);
    }
    return MovieMapper.movieDetailsToEntity(MovieDetails.fromJson(localized));
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    return _getMovies(
      '/search/${contentType.tmdbPath}',
      query: {'query': query},
    );
  }
}
