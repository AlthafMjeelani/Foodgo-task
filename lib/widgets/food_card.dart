import 'package:flutter/material.dart';

import '../config/app_theme.dart';

class FoodItem {
  const FoodItem({
    required this.name,
    required this.description,
    required this.rating,
    required this.category,
    required this.imageAsset,
  });

  final String name;
  final String description;
  final double rating;
  final String category;
  final String imageAsset;
}

class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final FoodItem item;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                item.imageAsset,
                fit: BoxFit.contain,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            item.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.muted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: AppColors.yellow, size: 16),
              const SizedBox(width: 3),
              Text(
                item.rating.toStringAsFixed(1),
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onFavoriteTap,
                behavior: HitTestBehavior.opaque,
                child: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: isFavorite ? AppColors.coral : AppColors.dark,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
