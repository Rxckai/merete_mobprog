import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // 20 notifications made from a list of people (name + profile picture).
  static const List<Map<String, String>> _people = [
    {'name': 'Juan Dela Cruz', 'avatar': 'assets/images/juan.png'},
    {'name': 'Maria Santos', 'avatar': 'assets/images/maria.jpg'},
    {'name': 'Carlo Mendoza', 'avatar': 'assets/images/carlo.jpg'},
    {'name': 'Paolo Reyes', 'avatar': 'assets/images/paolo.jpg'},
    {'name': 'Bea Villanueva', 'avatar': 'assets/images/bea.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    // ListView.builder only builds the rows that are on screen.
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        final person = _people[index % _people.length];
        return NotificationWidget(
          userName: person['name']!,
          avatarPath: person['avatar'],
          postTitle: 'Post ${index + 1}',
          description: 'Notification number ${index + 1}',
        );
      },
    );
  }
}
