import 'package:cinemapedia/config/constants/movie_country.dart';
import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/infraestructure/datasources/moviedb_datasource.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('TV mode uses TV endpoints and regional content ratings', () async {
    dotenv.loadFromString(envString: 'THE_MOVIEDB_KEY=test');
    final requests = <RequestOptions>[];
    final show = {
      'id': 7,
      'name': 'Serie',
      'original_name': 'Original',
      'overview': 'Sinopsis',
      'poster_path': '/show.jpg',
      'first_air_date': '2025-03-12',
      'genres': [
        {'id': 18, 'name': 'Drama'},
      ],
    };
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            requests.add(request);
            final Object data = switch (request.path) {
              '/tv/7' => show,
              '/tv/7/content_ratings' => {
                'results': [
                  {'iso_3166_1': 'US', 'rating': 'TV-14'},
                  {'iso_3166_1': 'MX', 'rating': 'B15'},
                ],
              },
              '/tv/7/videos' => {'results': []},
              _ => {
                'results': [show],
              },
            };
            handler.resolve(Response(requestOptions: request, data: data));
          },
        ),
      );
    final source = MoviedbDatasource(
      country: MovieCountry.mexico,
      contentType: ContentType.series,
      client: dio,
    );

    expect((await source.getMoviesByCountry()).single.catalogId, 'tv/7');
    expect(requests.last.queryParameters['with_origin_country'], 'MX');
    await source.getNowPlaying();
    await source.getUpcoming(page: 2);
    expect(requests.last.queryParameters['first_air_date.gte'], isNotNull);
    expect(requests.last.queryParameters['page'], 2);
    await source.getPopular();
    await source.getTopRated();
    await source.searchMovies('serie');
    final detail = await source.getMovieById('tv/7');
    expect(detail.genreIds, ['Drama']);
    expect(detail.releaseDate, DateTime(2025, 3, 12));
    expect(await source.getCertification('tv/7'), 'B15');
    expect(
      (await source.getSimilarMovies('tv/7')).single.contentType,
      ContentType.series,
    );
    await source.getVideos('tv/7');
    expect(requests.map((request) => request.path).toSet(), {
      '/discover/tv',
      '/tv/on_the_air',
      '/tv/popular',
      '/tv/top_rated',
      '/search/tv',
      '/tv/7',
      '/tv/7/content_ratings',
      '/tv/7/similar',
      '/tv/7/videos',
    });
  });
}
