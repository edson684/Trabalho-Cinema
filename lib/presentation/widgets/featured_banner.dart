// lib/presentation/widgets/featured_banner.dart

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/movie_model.dart';

class FeaturedBanner extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const FeaturedBanner({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Backdrop
          SizedBox(
            height: 240,
            width: double.infinity,
            child: movie.backdropPath != null
                ? CachedNetworkImage(
                    imageUrl:
                        '${AppConstants.tmdbImageOriginal}${movie.backdropPath}',
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) =>
                        Container(color: const Color(0xFF1A1A1A)),
                  )
                : Container(color: const Color(0xFF1A1A1A)),
          ),
          // Gradient overlay
          Container(
            height: 240,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.85),
                ],
              ),
            ),
          ),
          // Content
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('EM DESTAQUE',
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1)),
                ),
                const SizedBox(height: 6),
                Text(
                  movie.title,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 14, color: Color(0xFFFFC107)),
                    const SizedBox(width: 4),
                    Text(movie.rating,
                        style: const TextStyle(fontSize: 13)),
                    const SizedBox(width: 12),
                    Text(movie.year,
                        style: TextStyle(
                            fontSize: 13, color: Colors.white54)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
