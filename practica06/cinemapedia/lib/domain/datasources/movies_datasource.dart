import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/entities/movie_trailer.dart';

abstract class MoviesDatasource {
  Future<List<Movie>> getMoviesByCountry({int page = 1});

  Future<List<Movie>> getNowPlaying({int page = 1});

  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<List<MovieTrailer>> getVideos(String movieId);
  Future<MovieTrailer?> getTrailer(String movieId) async =>
      (await getVideos(movieId)).where((video) => video.isTrailer).firstOrNull;

  Future<String?> getCertification(String movieId);

  Future<List<Movie>> getSimilarMovies(String movieId);

  Future<Movie> getMovieById(String id);

  Future<List<Movie>> searchMovies(String query);
}
