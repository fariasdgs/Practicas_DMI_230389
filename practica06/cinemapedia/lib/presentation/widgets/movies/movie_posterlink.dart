import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviePosterLink extends StatelessWidget {
  final Movie movie;
  const MoviePosterLink({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        movie.detailLocation(
          GoRouterState.of(context).pathParameters['page'] ?? '0',
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          movie.posterPath,
          errorBuilder: (_, _, _) => const AspectRatio(
            aspectRatio: 2 / 3,
            child: Icon(Icons.movie_outlined),
          ),
        ),
      ),
    );
  }
}
