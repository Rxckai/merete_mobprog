import 'package:material_ui/material_ui.dart';

/// Enhancement 1: one image widget that works with BOTH
/// an asset path ('assets/images/x.jpg') and a network URL ('https://...').
///
/// - empty or null value -> [fallback] is shown
/// - network image still loading -> a small spinner
/// - image fails to load (bad path / no internet) -> [fallback] is shown
class AppImage extends StatelessWidget {
  final String? source;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallback;

  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  static bool isEmpty(String? source) => source == null || source.trim().isEmpty;

  static bool isNetwork(String? source) =>
      !isEmpty(source) &&
      (source!.startsWith('http://') || source.startsWith('https://'));

  Widget _fallback() =>
      fallback ??
      Container(
        width: width,
        height: height,
        color: Colors.grey[800],
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
      );

  @override
  Widget build(BuildContext context) {
    if (isEmpty(source)) return _fallback();

    if (isNetwork(source)) {
      return Image.network(
        source!,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height ?? 200, // post images have no fixed height
            color: Colors.grey[900],
            alignment: Alignment.center,
            child: const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }

    return Image.asset(
      source!,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}
