import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  // Enhancement 1: 10 posts. Each post has its own number of likes,
  // comments and shares, its own date, and either an image or a placeholder.
  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Doctor Doom',
      'avatarPath': 'assets/images/av_doom.jpg',
      'postContent': 'I am Doomsday.',
      'hashtag': '#VillainsAssemble',
      'date': 'December 18',
      'imagePath': 'assets/images/doomsday.jpg',
      'likes': 100000,
      'comments': 42,
      'shares': 5,
    },
    {
      'userName': 'Thor',
      'avatarPath': 'assets/images/av_thor.jpg',
      'postContent': 'Another storm over New Asgard.',
      'date': 'December 1',
      'likes': 120000,
      'comments': 860,
      'shares': 210,
    },
    {
      'userName': 'Captain America',
      'avatarPath': 'assets/images/av_captain.jpg',
      'postContent': 'Avengers, assemble. The full team for Doomsday.',
      'hashtag': '#AvengersAssemble',
      'date': 'November 30',
      'imagePath': 'assets/images/post_cast.jpg',
      'likes': 98000,
      'comments': 540,
      'shares': 120,
    },
    {
      'userName': 'Mr. Fantastic',
      'avatarPath': 'assets/images/av_fantastic.jpg',
      'postContent': 'Lab day. Testing a new formula.',
      'date': 'November 28',
      'likes': 75000,
      'comments': 310,
      'shares': 64,
    },
    {
      'userName': 'Yelena',
      'avatarPath': 'assets/images/av_yelena.jpg',
      'postContent': 'Quiet night in the city.',
      'date': 'November 25',
      'likes': 64000,
      'comments': 220,
      'shares': 40,
    },
    {
      'userName': 'Ant-Man',
      'avatarPath': 'assets/images/av_antman.jpg',
      'postContent': 'Tiny upgrades on the suit.',
      'date': 'November 22',
      'likes': 41000,
      'comments': 180,
      'shares': 25,
    },
    {
      'userName': 'Loki',
      'avatarPath': 'assets/images/av_loki.jpg',
      'postContent': 'Glorious purpose, across every timeline.',
      'date': 'November 18',
      'likes': 150000,
      'comments': 1200,
      'shares': 300,
    },
    {
      'userName': 'Bucky',
      'avatarPath': 'assets/images/av_bucky.jpg',
      'postContent': 'Back in New York.',
      'date': 'November 15',
      'likes': 52000,
      'comments': 400,
      'shares': 88,
    },
    {
      'userName': 'Shang-Chi',
      'avatarPath': 'assets/images/av_shangchi.jpg',
      'postContent': 'Training day.',
      'date': 'November 10',
      'likes': 23000,
      'comments': 95,
      'shares': 12,
    },
    {
      'userName': 'Professor X',
      'avatarPath': 'assets/images/av_profx.jpg',
      'postContent': 'Thinking about the future...',
      'date': 'November 5',
      'imagePath': 'assets/images/post_profx.jpg',
      'likes': 47000,
      'comments': 260,
      'shares': 51,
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
