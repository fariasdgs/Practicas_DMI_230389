import 'package:cinemapedia/config/constants/cinema_preferences.dart';
import 'package:cinemapedia/config/constants/movie_country.dart';
import 'package:flutter_riverpod/legacy.dart';

const movieCountryPreference = 'catalog_country';

final movieCountryProvider = StateProvider<MovieCountry>((ref) {
  final saved = ref
      .watch(cinemaPreferencesProvider)
      ?.getString(movieCountryPreference);
  return MovieCountry.values
          .where((country) => country.name == saved)
          .firstOrNull ??
      MovieCountry.mexico;
});
