import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class CorsImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;

  const CorsImage({
    Key? key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.errorBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // For web, use Image.network with headers
      return Image.network(
        imageUrl,
        fit: fit,
        errorBuilder: errorBuilder,
        // Add cache headers to help with CORS
        headers: const {
          'Access-Control-Allow-Origin': '*',
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
      );
    } else {
      // For mobile, use regular Image.network
      return Image.network(
        imageUrl,
        fit: fit,
        errorBuilder: errorBuilder,
      );
    }
  }
}
