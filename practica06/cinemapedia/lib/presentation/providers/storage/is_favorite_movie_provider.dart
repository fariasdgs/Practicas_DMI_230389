import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'favorite_movies_provider.dart';
import 'local_storage_provider.dart';

final isFavoriteMovieProvider = FutureProvider.autoDispose.family<bool, int>((
  ref,
  movieId,
) {
  return ref.watch(
    isFavoriteInCatalogProvider((ContentType.movie, movieId)).future,
  );
});

final isFavoriteInCatalogProvider = FutureProvider.autoDispose
    .family<bool, (ContentType, int)>((ref, item) {
      final (type, id) = item;
      ref.watch(favoritesFor(type));
      return ref.watch(storageFor(type)).isFavoriteMovie(id);
    });
