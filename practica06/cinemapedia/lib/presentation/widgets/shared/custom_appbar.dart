import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:flutter/material.dart';
import 'package:cinemapedia/presentation/widgets/movies/country_selector.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:cinemapedia/domain/entities/movie.dart';

import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(movieCountryProvider);
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      top: false,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 32,
                width: 32,
                semanticLabel: 'Logo Cinemapedia',
              ),
              const SizedBox(width: 5),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      constraints.maxWidth < 180
                          ? 'CINEMAPEDIA -\n230389'
                          : 'CINEMAPEDIA - 230389',
                      semanticsLabel: 'CINEMAPEDIA - 230389',
                      style: titleStyle,
                    ),
                  ),
                ),
              ),
              const CountrySelector(),
              IconButton(
                tooltip: country.catalogText(
                  'search',
                  ref.watch(contentTypeProvider),
                ),
                onPressed: () => openMovieSearch(context, ref),
                icon: const Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> openMovieSearch(BuildContext context, WidgetRef ref) async {
  final country = ref.read(movieCountryProvider);
  final tab = GoRouterState.of(context).pathParameters['page'] ?? '0';
  final movie = await showSearch<Movie?>(
    query: ref.read(searchQueryProvider),
    context: context,
    delegate: SearchMovieDelegate(
      country: country,
      contentType: ref.read(contentTypeProvider),
      initialMovies: ref.read(searchedMoviesProvider),
      searchMovies: ref
          .read(searchedMoviesProvider.notifier)
          .searchMoviesByQuery,
    ),
  );
  if (movie != null && context.mounted) {
    context.push(movie.detailLocation(tab));
  }
}
