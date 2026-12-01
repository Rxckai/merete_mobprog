import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // 20 notifications made from a list of people (name + profile picture).
  static const List<Map<String, String>> _people = [
    {'name': 'Tony Stark', 'avatar': 'assets/images/av_ironman.jpg'},
    {'name': 'Steve Rogers', 'avatar': 'assets/images/av_steve.jpg'},
    {'name': 'Thor Odinson', 'avatar': 'assets/images/av_thor.jpg'},
    {'name': 'Natasha Romanoff', 'avatar': 'assets/images/av_natasha.jpg'},
    {'name': 'Bruce Banner', 'avatar': 'assets/images/av_bruce.jpg'},
    {'name': 'Clint Barton', 'avatar': 'assets/images/av_clint.jpg'},
    {'name': 'Peter Parker', 'avatar': 'assets/images/av_peter.jpg'},
    {'name': 'Stephen Strange', 'avatar': 'assets/images/av_strange.jpg'},
    {'name': 'Wanda Maximoff', 'avatar': 'assets/images/av_wanda.jpg'},
    {'name': 'Sam Wilson', 'avatar': 'assets/images/av_sam.jpg'},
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
