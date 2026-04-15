import 'package:cinefolk/features/movies/presentation/providers/movie_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieDetailsScreen extends ConsumerWidget {
  final int movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieAsync = ref.watch(movieDetailsFutureProvider(movieId));

    return Scaffold(
      appBar: AppBar(title: const Text("Movie Details")),
      body: movieAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (e, _) {
          return Center(child: Text("Some Error Occured"));
        },

        data: (movie) {
          if (movie == null) {
            return const Center(child: Text("No Data"));
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                  height: 200,
                ),

                const SizedBox(height: 10),

                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(movie.overview),

                const SizedBox(height: 8),

                Text("⭐ ${movie.voteAverage}"),

                if (movie.runtime != null)
                  Text("Runtime: ${movie.runtime} min"),

                if (movie.tagline != null)
                  Text("Tagline: ${movie.tagline}"),
              ],
            ),
          );
        },
      ),
    );
  }
}