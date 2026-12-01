import 'package:cinemapedia/config/constants/movie_country.dart';
import 'package:cinemapedia/domain/entities/content_type.dart';
import 'package:cinemapedia/presentation/providers/movies/content_type_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_country_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CinemaDrawer extends ConsumerWidget {
  final int currentIndex;
  const CinemaDrawer({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(movieCountryProvider);
    final content = ref.watch(contentTypeProvider);
    const destinations = [
      ('home', Icons.home_outlined, 0, ContentType.movie),
      ('series', Icons.tv_outlined, 0, ContentType.series),
      ('popular', Icons.category_outlined, 1, null),
      ('favorites', Icons.favorite_border, 2, null),
    ];
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 72,
                    semanticLabel: 'Logo Cinemapedia',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'CINEMAPEDIA',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text('230389 · ${selected.flag} ${selected.name}'),
                ],
              ),
            ),
            for (final (label, icon, index, type) in destinations)
              ListTile(
                leading: Icon(icon),
                title: Text(selected.text(label)),
                selected:
                    currentIndex == index && (type == null || type == content),
                onTap: () {
                  if (type != null) {
                    ref.read(contentTypeProvider.notifier).state = type;
                  }
                  Navigator.of(context).pop();
                  if (currentIndex != index) context.go('/home/$index');
                },
              ),
            ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: Text(selected.text('notifications')),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/notificaciones');
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(selected.text('account')),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/cuenta');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: Text(selected.text('settings')),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/configuracion');
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(selected.text('country')),
            ),
            for (final country in MovieCountry.values)
              ListTile(
                leading: Text(
                  country.flag,
                  style: const TextStyle(fontSize: 25),
                ),
                title: Text(country.name),
                subtitle: Text('${country.continent} · ${country.language}'),
                selected: country == selected,
                trailing: country == selected ? const Icon(Icons.check) : null,
                onTap: () {
                  Navigator.of(context).pop();
                  ref.read(movieCountryProvider.notifier).state = country;
                },
              ),
          ],
        ),
      ),
    );
  }
}
