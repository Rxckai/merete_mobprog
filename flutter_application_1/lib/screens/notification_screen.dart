import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // 20 notifications made from a list of names.
  static const List<String> _names = [
    'Juan Dela Cruz',
    'Maria Santos',
    'Jose Rizal',
    'Andres Bonifacio',
    'Gabriela Silang',
  ];

  @override
  Widget build(BuildContext context) {
    // ListView.builder only builds the rows that are on screen.
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return NotificationWidget(
          userName: _names[index % _names.length],
          postTitle: 'Post ${index + 1}',
          description: 'Notification number ${index + 1}',
        );
      },
    );
  }
}
