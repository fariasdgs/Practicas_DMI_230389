import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_mansory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PopularView extends ConsumerWidget {
  const PopularView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(movieCountryProvider);
    final type = ref.watch(contentTypeProvider);
    final state = ref.watch(popularMoviesProvider);
    final load = ref.read(popularMoviesProvider.notifier).loadNextPage;
    return SafeArea(
      child: Column(
        children: [
          ListTile(title: Text(country.text('popular'))),
          Expanded(
            child: NotificationListener<ScrollUpdateNotification>(
              onNotification: (event) {
                if (event.metrics.extentAfter < 200 && state.error == null) {
                  load();
                }
                return false;
              },
              child: MovieMasonry(
                key: ValueKey((country, type)),
                movies: state.movies,
              ),
            ),
          ),
          if (state.isLoading) const LinearProgressIndicator(),
          if (state.error != null) Text(country.text('error')),
          if (state.movies.isEmpty && !state.hasMore)
            Text(country.catalogText('empty', type)),
          if (state.hasMore && !state.isLoading)
            TextButton(
              onPressed: load,
              child: Text(country.text(state.error == null ? 'next' : 'retry')),
            ),
        ],
      ),
    );
  }
}
