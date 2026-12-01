import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  // Enhancement 1: 10 posts. Each post has its own number of likes,
  // comments and shares, its own date, and either an image or a placeholder.
  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Avengers Doomsday',
      'avatarPath': 'assets/images/doomsday.jpg',
      'postContent': 'I am Doomsday.',
      'hashtag': '#VillainsAssemble',
      'date': 'December 18',
      'imagePath': 'assets/images/doomsday.jpg',
      'likes': 100000,
      'comments': 42,
      'shares': 5,
    },
    {
      'userName': 'Tony Stark',
      'avatarPath': 'assets/images/av_ironman.jpg',
      'postContent': 'Upgrading the suit again. Version 85.',
      'hashtag': '#IAmIronMan',
      'date': 'December 1',
      'imagePath': 'assets/images/post_tony.jpg',
      'likes': 120000,
      'comments': 860,
      'shares': 210,
    },
    {
      'userName': 'Steve Rogers',
      'avatarPath': 'assets/images/av_steve.jpg',
      'postContent': 'On your left.',
      'hashtag': '#AvengersAssemble',
      'date': 'November 30',
      'imagePath': 'assets/images/post_run.jpg',
      'likes': 98000,
      'comments': 540,
      'shares': 120,
    },
    {
      'userName': 'Thor Odinson',
      'avatarPath': 'assets/images/av_thor.jpg',
      'postContent': 'Another storm over New Asgard.',
      'date': 'November 28',
      'imagePath': 'assets/images/post_thor.jpg',
      'likes': 75000,
      'comments': 310,
      'shares': 64,
    },
    {
      'userName': 'Natasha Romanoff',
      'avatarPath': 'assets/images/av_natasha.jpg',
      'postContent': 'Quiet night. For now.',
      'date': 'November 25',
      'imagePath': 'assets/images/post_natasha.jpg',
      'likes': 64000,
      'comments': 220,
      'shares': 40,
    },
    {
      'userName': 'Bruce Banner',
      'avatarPath': 'assets/images/av_bruce.jpg',
      'postContent': 'Lab day. Staying calm.',
      'date': 'November 22',
      'imagePath': 'assets/images/post_bruce.jpg',
      'likes': 41000,
      'comments': 180,
      'shares': 25,
    },
    {
      'userName': 'Clint Barton',
      'avatarPath': 'assets/images/av_clint.jpg',
      'postContent': 'Still never miss.',
      'date': 'November 18',
      'imagePath': 'assets/images/post_clint.jpg',
      'likes': 23000,
      'comments': 95,
      'shares': 12,
    },
    {
      'userName': 'Peter Parker',
      'avatarPath': 'assets/images/av_peter.jpg',
      'postContent': 'Back in Queens. Who needs help?',
      'hashtag': '#FriendlyNeighborhood',
      'date': 'November 15',
      'imagePath': 'assets/images/post_peter.jpg',
      'likes': 150000,
      'comments': 1200,
      'shares': 300,
    },
    {
      'userName': 'Stephen Strange',
      'avatarPath': 'assets/images/av_strange.jpg',
      'postContent': 'I looked forward in time.',
      'date': 'November 10',
      'imagePath': 'assets/images/post_strange.jpg',
      'likes': 52000,
      'comments': 400,
      'shares': 88,
    },
    {
      'userName': 'Wanda Maximoff',
      'avatarPath': 'assets/images/av_wanda.jpg',
      'postContent': 'Something new is coming...',
      'date': 'November 5',
      'hasPlaceholder': true,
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
