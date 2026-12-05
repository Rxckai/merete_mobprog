import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // 20 notifications made from a list of people (name + profile picture).
  // Lab 3: 'avatar' can be an asset path or a network URL.
  // An empty value ('') shows the person's initials instead.
  static const List<Map<String, String>> _people = [
    {'name': 'Black Panther', 'avatar': 'assets/images/av_panther.jpg'},
    {'name': 'Namor', 'avatar': 'assets/images/av_namor.jpg'},
    {'name': 'M\'Baku', 'avatar': 'assets/images/av_mbaku.jpg'},
    {'name': 'Red Guardian', 'avatar': 'assets/images/av_redguardian.jpg'},
    {'name': 'Ghost', 'avatar': ''}, // empty -> initials
    {'name': 'John Walker', 'avatar': 'assets/images/av_johnwalker.jpg'},
    {
      'name': 'Bob',
      'avatar': 'https://api.dicebear.com/9.x/avataaars/png?seed=Bob',
    }, // network
    {'name': 'The Falcon', 'avatar': 'assets/images/av_falcon.jpg'},
    {'name': 'Beast', 'avatar': 'assets/images/av_beast.jpg'},
    {'name': 'Invisible Woman', 'avatar': 'assets/images/av_invisible.jpg'},
    {'name': 'The Thing', 'avatar': 'assets/images/av_thing.jpg'},
    {'name': 'Human Torch', 'avatar': 'assets/images/av_torch.jpg'},
    {'name': 'Magneto', 'avatar': 'assets/images/av_magneto.jpg'},
    {'name': 'Cyclops', 'avatar': 'assets/images/av_cyclops.jpg'},
    {'name': 'Mystique', 'avatar': 'assets/images/av_mystique.jpg'},
    {'name': 'Nightcrawler', 'avatar': 'assets/images/av_nightcrawler.jpg'},
    {
      'name': 'Gambit',
      'avatar': 'https://api.dicebear.com/9.x/avataaars/png?seed=Gambit',
    }, // network
    {'name': 'Doctor Doom', 'avatar': 'assets/images/av_doom.jpg'},
    {'name': 'Thor', 'avatar': 'assets/images/av_thor.jpg'},
    {'name': 'Loki', 'avatar': 'assets/images/av_loki.jpg'},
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
          // Lab 4A: details shown on the DetailScreen.
          date: 'December ${20 - index}',
          numOfLikes: (index + 1) * 25,
        );
      },
    );
  }
}
