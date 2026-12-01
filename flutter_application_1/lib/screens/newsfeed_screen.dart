import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  // Enhancement 1: 10 posts. Each post has its own number of likes,
  // comments and shares, its own date, and either an image,
  // a placeholder, or nothing.
  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Avengers Doomsday',
      'postContent': 'I am Doomsday.',
      'hashtag': '#VillainsAssemble',
      'date': 'December 18',
      'avatarPath': 'assets/images/doomsday.jpg',
      'imagePath': 'assets/images/doomsday.jpg',
      'likes': 100000,
      'comments': 42,
      'shares': 5,
    },
    {
      'userName': 'Juan Dela Cruz',
      'postContent': 'Finally finished my Flutter lab activity!',
      'hashtag': '#MobileProgramming',
      'date': 'November 24',
      'avatarPath': 'assets/images/juan.png',
      'imagePath': 'assets/images/post_laptop.jpg',
      'likes': 58,
      'comments': 3,
      'shares': 1,
    },
    {
      'userName': 'Maria Santos',
      'avatarPath': 'assets/images/maria.jpg',
      'postContent': 'Kicking off the holiday season!',
      'date': 'December 2',
      'imagePath': 'assets/images/post_holiday.jpg',
      'likes': 250,
      'comments': 12,
      'shares': 4,
    },
    {
      'userName': 'Carlo Mendoza',
      'avatarPath': 'assets/images/carlo.jpg',
      'postContent': 'Kamusta',
      'date': 'October 11',
      'likes': 100,
      'comments': 8,
      'shares': 0,
    },
    {
      'userName': 'Paolo Reyes',
      'avatarPath': 'assets/images/paolo.jpg',
      'postContent': 'Morning run done.',
      'date': 'November 30',
      'imagePath': 'assets/images/post_run.jpg',
      'likes': 75,
      'comments': 2,
      'shares': 1,
    },
    {
      'userName': 'Bea Villanueva',
      'avatarPath': 'assets/images/bea.jpg',
      'postContent': 'Who is going to the seminar tomorrow?',
      'date': 'November 28',
      'likes': 34,
      'comments': 15,
      'shares': 0,
    },
    {
      'userName': 'Miguel Torres',
      'avatarPath': 'assets/images/miguel.jpg',
      'postContent': 'New wallpaper for my laptop.',
      'date': 'November 20',
      'imagePath': 'assets/images/post_wallpaper.jpg',
      'likes': 1500,
      'comments': 40,
      'shares': 22,
    },
    {
      'userName': 'Angela Cruz',
      'avatarPath': 'assets/images/angela.jpg',
      'imagePath': 'assets/images/post_food.jpg',
      'postContent': 'Lutong bahay ngayong gabi.',
      'date': 'November 15',
      'likes': 420,
      'comments': 27,
      'shares': 3,
    },
    {
      'userName': 'Joshua Ramos',
      'avatarPath': 'assets/images/joshua.jpg',
      'postContent': 'Throwback to our class trip.',
      'date': 'November 9',
      'imagePath': 'assets/images/post_trip.jpg',
      'likes': 3000,
      'comments': 96,
      'shares': 10,
    },
    {
      'userName': 'Nicole Garcia',
      'avatarPath': 'assets/images/nicole.jpg',
      'imagePath': 'assets/images/post_beach.jpg',
      'postContent': 'Beach day!',
      'date': 'November 1',
      'likes': 12,
      'comments': 1,
      'shares': 0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // ListView.builder only builds the posts that are on screen.
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsfeedCard(
          userName: post['userName'],
          postContent: post['postContent'],
          hashtag: post['hashtag'],
          date: post['date'],
          avatarPath: post['avatarPath'],
          imagePath: post['imagePath'],
          hasPlaceholder: post['hasPlaceholder'] ?? false,
          numOfLikes: post['likes'],
          numOfComments: post['comments'],
          numOfShares: post['shares'],
        );
      },
    );
  }
}
