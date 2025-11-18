// =================================================================
// FILE: lib/screens/add_recipe_screen.dart
// =================================================================
// Topics Covered:
// - Stateful Widget
// - Form Handling
// - Managing Data List
// - TextEditingController
// - Dropdown, TextField, ListView
// - Containers, Padding, Rows & Columns
// - Buttons (ElevatedButton)
// - Passing Function as Parameter
// =================================================================

import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/storage_service.dart';
import '../constants/countries.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({Key? key}) : super(key: key);

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final StorageService _storageService = StorageService();

  // TextEditingControllers for form inputs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _ingredientNameController = TextEditingController();
  final TextEditingController _ingredientMeasureController = TextEditingController();

  String? _selectedCountry;
  final List<Ingredient> _ingredients = [];

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _instructionsController.dispose();
    _imageController.dispose();
    _ingredientNameController.dispose();
    _ingredientMeasureController.dispose();
    super.dispose();
  }

  void _addIngredient() {
    if (_ingredientNameController.text.trim().isNotEmpty) {
      setState(() {
        _ingredients.add(
          Ingredient(
            name: _ingredientNameController.text.trim(),
            measure: _ingredientMeasureController.text.trim(),
          ),
        );
        _ingredientNameController.clear();
        _ingredientMeasureController.clear();
      });
    }
  }

  void _removeIngredient(int index) {
    setState(() {
      _ingredients.removeAt(index);
    });
  }

  Future<void> _submitRecipe() async {
    if (_formKey.currentState!.validate() && _ingredients.isNotEmpty) {
      // Create recipe object
      Map<int, Ingredient> ingredientsMap = {};
      for (int i = 0; i < _ingredients.length; i++) {
        ingredientsMap[i + 1] = _ingredients[i];
      }

      final recipe = Recipe(
        idMeal: 'custom-${DateTime.now().millisecondsSinceEpoch}',
        strMeal: _nameController.text,
        strArea: _selectedCountry!,
        strCategory: _categoryController.text,
        strInstructions: _instructionsController.text,
        strMealThumb: _imageController.text.isNotEmpty
            ? _imageController.text
            : 'https://via.placeholder.com/300x200?text=Custom+Recipe',
        ingredients: ingredientsMap,
        isCustom: true,
      );

      await _storageService.addFavorite(recipe);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Recipe created successfully!')),
        );

        // Clear form
        _nameController.clear();
        _categoryController.clear();
        _instructionsController.clear();
        _imageController.clear();
        setState(() {
          _selectedCountry = null;
          _ingredients.clear();
        });
      }
    } else if (_ingredients.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one ingredient')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Topic: AppBar
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.add_circle),
            SizedBox(width: 8),
            Text('Create Custom Recipe'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          // Topic: Column layout
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Recipe Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Recipe Name *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter recipe name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Country Dropdown
              DropdownButtonFormField<String>(
                value: _selectedCountry,
                decoration: const InputDecoration(
                  labelText: 'Country *',
                  border: OutlineInputBorder(),
                ),
                // Topic: Managing Data List - Loop
                items: countries.map((country) {
                  return DropdownMenuItem(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCountry = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a country';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Category
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category *',
                  hintText: 'e.g., Dessert, Main Course, Appetizer',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter category';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Ingredients Section
              const Text(
                'Ingredients *',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              
              // Topic: Row with Expanded widgets
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _ingredientMeasureController,
                      decoration: const InputDecoration(
                        hintText: 'Amount',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _addIngredient(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _ingredientNameController,
                      decoration: const InputDecoration(
                        hintText: 'Ingredient name',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) => _addIngredient(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Topic: Button with callback (Passing Function as Parameter)
                  ElevatedButton(
                    onPressed: _addIngredient,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                    ),
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Ingredients List
              // Topic: Conditional rendering
              if (_ingredients.isEmpty)
                // Topic: Container with decoration
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'No ingredients added yet. Add at least one ingredient.',
                    style: TextStyle(color: Colors.blue),
                  ),
                )
              else
                // Topic: Container with border
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  // Topic: ListView with ListTile
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _ingredients.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(_ingredients[index].toString()),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          // Topic: Passing Function as Parameter
                          onPressed: () => _removeIngredient(index),
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 16),

              // Instructions
              TextFormField(
                controller: _instructionsController,
                decoration: const InputDecoration(
                  labelText: 'Instructions *',
                  hintText: 'Enter cooking instructions step by step...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter instructions';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Image URL
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(
                  labelText: 'Image URL (optional)',
                  hintText: 'https://example.com/image.jpg',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Text(
                    '➕ Create Recipe',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}