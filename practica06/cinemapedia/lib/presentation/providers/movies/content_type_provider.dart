import 'package:cinemapedia/config/constants/cinema_preferences.dart';
import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:flutter_riverpod/legacy.dart';

const contentTypePreference = 'catalog_content';

final contentTypeProvider = StateProvider<ContentType>((ref) {
  final saved = ref
      .watch(cinemaPreferencesProvider)
      ?.getString(contentTypePreference);
  return ContentType.values.where((type) => type.name == saved).firstOrNull ??
      ContentType.movie;
});
