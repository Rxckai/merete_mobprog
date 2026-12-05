import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/widgets/app_image.dart';

/// The post's image area as its own reusable widget.
///
/// [imagePath] can be an asset path or a network URL (Lab 3, Enhancement 1).
///  - fades in when an asset has loaded
///  - shows a "broken image" box if it can't load
///  - tap to open the image full screen with pinch-to-zoom
///
/// It is a StatefulWidget so each image gets its own Hero tag. The same
/// picture can now appear in the Newsfeed AND on the Profile wall, and two
/// Heroes with the same tag on one page would crash the full-screen view.
class PostImage extends StatefulWidget {
  final String imagePath;

  const PostImage({super.key, required this.imagePath});

  @override
  State<PostImage> createState() => _PostImageState();
}

class _PostImageState extends State<PostImage> {
  final Object _heroTag = Object();

  Widget _brokenImage() => Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        color: Colors.grey[800],
        child: const Icon(Icons.broken_image, color: Colors.grey, size: 48),
      );

  @override
  Widget build(BuildContext context) {
    final Widget image = AppImage.isNetwork(widget.imagePath)
        ? AppImage(
            source: widget.imagePath,
            width: double.infinity,
            fallback: _brokenImage(),
          )
        : Image.asset(
            widget.imagePath,
            width: double.infinity,
            fit: BoxFit.cover,
            // Fade the image in once its first frame is ready.
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
              if (wasSynchronouslyLoaded) return child;
              return AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(milliseconds: 300),
                child: child,
              );
            },
            errorBuilder: (context, error, stackTrace) => _brokenImage(),
          );

    return GestureDetector(
      onTap: () => _openFullScreen(context),
      child: Hero(tag: _heroTag, child: image),
    );
  }

  void _openFullScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: Hero(
              tag: _heroTag,
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: AppImage(
                  source: widget.imagePath,
                  fit: BoxFit.contain,
                  fallback: _brokenImage(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
