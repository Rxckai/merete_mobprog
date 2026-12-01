import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';
import 'package:flutter_application_1/widgets/user_avatar.dart';

/// Profile tab: the user's own page with a cover, name, bio,
/// counts, an "Edit bio" button and the user's own posts.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _name = 'Mhark Denver Merete';
  String _bio = 'Flutter developer · Avengers fan';
  bool _following = false;
  int _followers = 1200;

  // Edit bio: opens a dialog and saves the new text with setState.
  Future<void> _editBio() async {
    final controller = TextEditingController(text: _bio);
    final newBio = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: fbLightPrimary,
        title: const Text('Edit bio'),
        content: TextField(
          controller: controller,
          maxLength: 60,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Write something...'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (newBio != null && newBio.isNotEmpty) {
      setState(() => _bio = newBio);
    }
  }

  // Follow / unfollow: the follower count goes up or down by one.
  void _toggleFollow() {
    setState(() {
      _following = !_following;
      _followers += _following ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final avatarRadius = ScreenUtil().setSp(45);

    return ListView(
      children: [
        // ---------- Cover + profile picture ----------
        SizedBox(
          height: ScreenUtil().setHeight(150) + avatarRadius,
          child: Stack(
            children: [
              Container(
                height: ScreenUtil().setHeight(150),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [fbSecondary, fbDarkPrimary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Positioned(
                left: ScreenUtil().setWidth(16),
                bottom: 0,
                child: CircleAvatar(
                  radius: avatarRadius + 3,
                  backgroundColor: fbPrimary,
                  child: UserAvatar(
                    name: _name,
                    radius: avatarRadius,
                    backgroundColor: fbLightPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),

        // ---------- Name, bio, counts ----------
        Padding(
          padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: _name,
                fontSize: ScreenUtil().setSp(22),
                fontWeight: FontWeight.bold,
                color: fbTextColorWhite,
              ),
              SizedBox(height: ScreenUtil().setHeight(4)),
              CustomText(
                text: _bio,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.white70,
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  _count('2', 'Posts'),
                  _count(_followers.toString(), 'Followers'),
                  _count('180', 'Following'),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _toggleFollow,
                      icon: Icon(_following ? Icons.check : Icons.person_add),
                      label: Text(_following ? 'Following' : 'Follow'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _following ? fbLightPrimary : fbPrimary,
                        foregroundColor: fbTextColorWhite,
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(8)),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _editBio,
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit bio'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: fbTextColorWhite,
                        side: const BorderSide(color: Colors.white24),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // ---------- My posts ----------
        Padding(
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(16),
            ScreenUtil().setHeight(12),
            ScreenUtil().setWidth(16),
            0,
          ),
          child: CustomText(
            text: 'Posts',
            fontSize: ScreenUtil().setSp(17),
            fontWeight: FontWeight.bold,
            color: fbTextColorWhite,
          ),
        ),
        const NewsfeedCard(
          userName: _name,
          postContent: 'Finished my Lab Activity 2A! Avengers, assemble.',
          hashtag: '#MobileProgramming',
          date: 'December 1',
          numOfLikes: 120,
          numOfComments: 14,
          numOfShares: 3,
        ),
        const NewsfeedCard(
          userName: _name,
          postContent: 'Who is ready for Avengers: Doomsday?',
          hashtag: '#AvengersDoomsday',
          date: 'November 28',
          imagePath: 'assets/images/post_cast.jpg',
          numOfLikes: 340,
          numOfComments: 52,
          numOfShares: 9,
        ),
      ],
    );
  }

  Widget _count(String number, String label) {
    return Padding(
      padding: EdgeInsets.only(right: ScreenUtil().setWidth(20)),
      child: Row(
        children: [
          CustomText(
            text: number,
            fontSize: ScreenUtil().setSp(14),
            fontWeight: FontWeight.bold,
            color: fbTextColorWhite,
          ),
          SizedBox(width: ScreenUtil().setWidth(4)),
          CustomText(
            text: label,
            fontSize: ScreenUtil().setSp(13),
            color: Colors.grey[400],
          ),
        ],
      ),
    );
  }
}
