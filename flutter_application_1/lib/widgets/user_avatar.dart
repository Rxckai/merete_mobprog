import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/app_image.dart';

/// Circular profile picture for a user.
///
/// [imagePath] can be an asset path or a network URL (Lab 3, Enhancement 1).
/// If it is null, empty, or fails to load, the user's initials are shown
/// on a colored circle instead.
class UserAvatar extends StatelessWidget {
  final String name;
  final String? imagePath;
  final double radius;
  final Color backgroundColor;

  const UserAvatar({
    super.key,
    required this.name,
    this.imagePath,
    this.radius = 20,
    this.backgroundColor = Colors.blueGrey,
  });

  String get _initials {
    final parts = name.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  Widget _initialsCircle() {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: Text(
        _initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: radius * 0.8,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Fallback when the value is empty.
    if (AppImage.isEmpty(imagePath)) return _initialsCircle();

    // Asset or network picture, cropped into a circle.
    return ClipOval(
      child: AppImage(
        source: imagePath,
        width: radius * 2,
        height: radius * 2,
        fallback: _initialsCircle(),
      ),
    );
  }
}
