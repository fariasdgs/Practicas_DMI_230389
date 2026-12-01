import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:cinemapedia/config/constants/movie_country.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CinemaSettingsScreen extends ConsumerWidget {
  const CinemaSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final country = ref.watch(movieCountryProvider);
    final content = ref.watch(contentTypeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(country.text('settings'))),
      body: ListView(
        children: [
          ListTile(title: Text(country.text('content'))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SegmentedButton<ContentType>(
              segments: [
                for (final type in ContentType.values)
                  ButtonSegment(
                    value: type,
                    label: Text(country.text(type.labelKey)),
                  ),
              ],
              selected: {content},
              onSelectionChanged: (selection) =>
                  ref.read(contentTypeProvider.notifier).state =
                      selection.single,
            ),
          ),
          const Divider(),
          ListTile(title: Text(country.text('language'))),
          for (final option in MovieCountry.values)
            ListTile(
              leading: Text(option.flag, style: const TextStyle(fontSize: 24)),
              title: Text(option.languageName),
              subtitle: Text(option.name),
              selected: country == option,
              trailing: country == option ? const Icon(Icons.check) : null,
              onTap: () =>
                  ref.read(movieCountryProvider.notifier).state = option,
            ),
        ],
      ),
    );
  }
}
