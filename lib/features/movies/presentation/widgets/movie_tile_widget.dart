import 'package:cinefolk/features/movies/presentation/providers/book_marks_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieListTile extends ConsumerWidget {
  final int movieId;
  final int userId;
  final String title;
  final String overview;
  final String? posterPath;
  final double rating;

  const MovieListTile({
    super.key,
    required this.movieId,
    required this.title,
    required this.overview,
    this.posterPath,
    required this.rating,
    required this.userId
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageUrl = posterPath != null
        ? "https://image.tmdb.org/t/p/w500$posterPath"
        : null;

    final bookmarkState = ref.watch(isBookmarkedProvider(BookmarkParams(movieId: movieId, userId: userId)));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 6,
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(16),
            ),
            child: imageUrl != null
                ? Image.network(
                    imageUrl,
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 100,
                    height: 150,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image, size: 40),
                  ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      bookmarkState.when(
                        data: (isBookmarked) {
                          return IconButton(
                            icon: Icon(
                              isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: isBookmarked
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                            onPressed: () {
                              ref
                                  .read(toggleBookMarkProvider)
                                  (movieId,!isBookmarked,userId);
                            },
                          );
                        },
                        loading: () => const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        error: (e, Stack) {
                          print(e);
                          return  const Icon(Icons.error);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    overview,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}