import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_appbar.dart';
import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_mansory.dart';
import 'package:flutter/material.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesView extends ConsumerWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(movieCountryProvider);
    final type = ref.watch(contentTypeProvider);
    final provider = favoritesFor(type);
    final favorites = ref.watch(provider);
    return SafeArea(
      child: favorites.when(
        loading: () =>
            const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: () => ref.read(provider.notifier).loadNextPage(),
            child: Text(country.text('retryFavorites')),
          ),
        ),
        data: (movies) => movies.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(country.catalogText('emptyFavorites', type)),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => openMovieSearch(context, ref),
                      icon: const Icon(Icons.search),
                      label: Text(country.catalogText('search', type)),
                    ),
                  ],
                ),
              )
            : MovieMasonry(
                key: ValueKey(type),
                movies: movies,
                loadNextPage: () async {
                  final previousCount =
                      ref.read(provider).asData?.value.length ?? 0;
                  await ref.read(provider.notifier).loadNextPage();
                  return (ref.read(provider).asData?.value ?? [])
                      .skip(previousCount)
                      .toList();
                },
              ),
      ),
    );
  }
}
