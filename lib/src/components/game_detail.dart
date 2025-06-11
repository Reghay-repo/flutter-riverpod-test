import 'package:fl_app/src/models/game/game.dart';
import 'package:flutter/material.dart';

class GameDetail extends StatelessWidget {
  final Game game;
  const GameDetail({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    // Get the current theme's text styles for consistent typography
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(

      body: SingleChildScrollView( // Allows content to scroll if it overflows
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Align children to the start (left)
          children: [
            // Game Image
            if (game.photo.isNotEmpty) // Only show image if URL is not empty
              Image.network(
                game.photo,
                width: double.infinity, // Take full width
                height: 250, // Fixed height for the image
                fit: BoxFit.cover, // Cover the box, cropping if necessary
                // Optional: Add a placeholder or error widget for image loading
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(Icons.broken_image, color: Colors.grey[600], size: 50),
                  ),
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 250,
                    color: Colors.grey[200],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
              ),
            // Padding for text content below the image
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Game Name (if not already in AppBar, you might place it here too)
                  // For now, let's keep it in the AppBar as per your initial code.
                  // You could uncomment below if you want it duplicated or only here:
                  // Text(
                  //   game.name,
                  //   style: textTheme.headlineLarge, // Use a large headline style
                  // ),
                  // SizedBox(height: 8),

                  // Console Information
                  if (game.console != null && game.console!.isNotEmpty) // Check if console is not null or empty
                    Text(
                      'Console: ${game.console}',
                      style: textTheme.titleLarge?.copyWith(color: Colors.grey[700]), // Slightly subdued title
                    ),
                  const SizedBox(height: 8),

                  // Release Year
                  Text(
                    'Release Year: ${game.releaseYear}',
                    style: textTheme.titleMedium, // Medium title style
                  ),
                  const SizedBox(height: 16),

                  // Placeholder for additional details or description (optional)
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
                    style: textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}