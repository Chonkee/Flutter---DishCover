import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/storage_service.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_details_modal.dart';
import '../widgets/edit_recipe_dialog.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final StorageService _storageService = StorageService();
  final TextEditingController _searchController = TextEditingController();

  List<Recipe> _favorites = [];
  List<Recipe> _filteredFavorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _searchController.addListener(_filterFavorites);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadFavorites() async {
    final favorites = await _storageService.loadFavorites();
    setState(() {
      _favorites = favorites;
      _filteredFavorites = favorites;
    });
  }

  void _filterFavorites() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredFavorites = _favorites
          .where((recipe) => recipe.strMeal.toLowerCase().contains(query))
          .toList();
    });
  }

  void _showRecipeDetails(Recipe recipe) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RecipeDetailsModal(recipe: recipe),
    );
  }

  void _showEditDialog(Recipe recipe) {
    showDialog(
      context: context,
      builder: (context) => EditRecipeDialog(
        recipe: recipe,
        onSave: (updatedRecipe) async {
          await _storageService.updateFavorite(updatedRecipe);
          await _loadFavorites();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Recipe updated!')),
            );
          }
        },
      ),
    );
  }

  Future<void> _removeRecipe(String recipeId) async {
    await _storageService.removeFavorite(recipeId);
    await _loadFavorites();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recipe removed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.favorite),
            SizedBox(width: 8),
            Text('My Favorites'),
          ],
        ),
      ),
      body: _favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text(
                    'No favorite recipes yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Start exploring and save your favorites!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: '🔍 Search favorites...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                    ),
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _filteredFavorites.length,
                    itemBuilder: (context, index) {
                      final recipe = _filteredFavorites[index];
                      return RecipeCard(
                        recipe: recipe,
                        onTap: () => _showRecipeDetails(recipe),
                        showRemoveButton: true,
                        showEditButton: recipe.isCustom,
                        onRemove: () => _removeRecipe(recipe.idMeal),
                        onEdit: recipe.isCustom ? () => _showEditDialog(recipe) : null,
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}