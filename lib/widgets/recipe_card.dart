import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onTap;
  final bool showFavoriteButton;
  final bool showRemoveButton;
  final bool showEditButton;
  final VoidCallback? onFavorite;
  final VoidCallback? onRemove;
  final VoidCallback? onEdit;

  const RecipeCard({
    Key? key,
    required this.recipe,
    required this.onTap,
    this.showFavoriteButton = false,
    this.showRemoveButton = false,
    this.showEditButton = false,
    this.onFavorite,
    this.onRemove,
    this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: CachedNetworkImage(
                imageUrl: recipe.strMealThumb,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey.shade200,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.error),
                ),
              ),
            ),
            // Recipe Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.strMeal,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 12, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            recipe.strArea,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (recipe.strCategory != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        recipe.strCategory!,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            // Action Buttons
            if (showFavoriteButton || showRemoveButton || showEditButton)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    if (showFavoriteButton && onFavorite != null)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onFavorite,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          child: const Text('❤️ Save', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    if (showRemoveButton && onRemove != null)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onRemove,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          child: const Text('🗑️ Remove', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    if (showEditButton && onEdit != null) ...[
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: onEdit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(8),
                        ),
                        child: const Icon(Icons.edit, size: 16),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}