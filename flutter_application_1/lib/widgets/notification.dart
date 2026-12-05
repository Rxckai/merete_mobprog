import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/screens/detail_screen.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/user_avatar.dart';

/// One row in the Notifications list:
/// profile picture, name, "Posted: ...", description, and a "more" icon.
/// Lab 4A: tapping it opens the DetailScreen of the post.
class NotificationWidget extends StatelessWidget {
  final String userName;
  final String postTitle;
  final String description;
  final String? avatarPath; // profile picture

  // Lab 4A: details passed to the DetailScreen.
  final String date;
  final int numOfLikes;
  final String imageUrl;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.postTitle,
    required this.description,
    this.avatarPath,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: userName,
                  postContent: postTitle,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarPath ?? '',
                ),
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserAvatar(
                  name: userName,
                  imagePath: avatarPath,
                  radius: ScreenUtil().setSp(20),
                  backgroundColor: fbLightPrimary,
                  // Enhancement 2: picture, or a person icon if there is none.
                  usePersonIcon: true,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(16),
                        fontWeight: FontWeight.bold,
                        color: fbTextColorWhite,
                      ),
                      CustomText(
                        text: 'Posted: $postTitle',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.white70,
                      ),
                      CustomText(
                        text: description,
                        fontSize: ScreenUtil().setSp(12),
                        fontStyle: FontStyle.italic,
                        color: Colors.white54,
                      ),
                      if (date.isNotEmpty)
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey,
                        ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.white70),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
