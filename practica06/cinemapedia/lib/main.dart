import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:cinemapedia/config/constants/cinema_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'presentation/notifications/notifications.dart';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:cinemapedia/config/constants/movie_country.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';

import 'package:cinemapedia/config/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'package:cinemapedia/config/database/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await db
  //     .into(db.favoriteMovies)
  //     .insert(
  //       FavoriteMoviesCompanion.insert(
  //         movieId: 1,
  //         backdropPath: 'backdropPath.png',
  //         originalTitle: 'My first movie',
  //         posterPath: 'posterPath.png',
  //         title: 'Mi primera película',
  //       ),
  //     );
  // final deleteQuery = db.delete(db.favoriteMovies);
  // await deleteQuery.go();

  // final movies = await db.select(db.favoriteMovies).get();
  // print('movies: $movies');

  await dotenv.load(fileName: '.env');

  final preferences = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [cinemaPreferencesProvider.overrideWithValue(preferences)],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(movieCountryProvider);
    final preferences = ref.watch(cinemaPreferencesProvider);
    ref.listen(movieCountryProvider, (_, country) {
      preferences?.setString(movieCountryPreference, country.code);
    });
    ref.listen(contentTypeProvider, (_, type) {
      preferences?.setString(contentTypePreference, type.name);
    });
    return MaterialApp.router(
      routerConfig: appRouter,
      builder: (_, child) => Directionality(
        textDirection: TextDirection.ltr,
        child: NotificationScope(router: appRouter, child: child!),
      ),
      locale: Locale(country.languageCode, country.code),
      supportedLocales: MovieCountry.values
          .map((item) => Locale(item.languageCode, item.code))
          .toList(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
      darkTheme: AppTheme().getTheme(brightness: Brightness.dark),
    );
  }
}
