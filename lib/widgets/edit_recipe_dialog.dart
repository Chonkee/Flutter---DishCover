import 'package:flutter/material.dart';
import '../models/recipe.dart';

class EditRecipeDialog extends StatefulWidget {
  final Recipe recipe;
  final Function(Recipe) onSave;

  const EditRecipeDialog({
    Key? key,
    required this.recipe,
    required this.onSave,
  }) : super(key: key);

  @override
  State<EditRecipeDialog> createState() => _EditRecipeDialogState();
}

class _EditRecipeDialogState extends State<EditRecipeDialog> {
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _instructionsController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.recipe.strMeal);
    _categoryController = TextEditingController(text: widget.recipe.strCategory ?? '');
    _instructionsController = TextEditingController(text: widget.recipe.strInstructions ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _save() {
    final updatedRecipe = widget.recipe.copyWith(
      strMeal: _nameController.text,
      strCategory: _categoryController.text,
      strInstructions: _instructionsController.text,
    );
    widget.onSave(updatedRecipe);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Recipe'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Recipe Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _instructionsController,
              decoration: const InputDecoration(
                labelText: 'Instructions',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          child: const Text('Save Changes'),
        ),
      ],
    );
  }
}