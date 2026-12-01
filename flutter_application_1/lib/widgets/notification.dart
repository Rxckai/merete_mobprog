import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/user_avatar.dart';

/// One row in the Notifications list:
/// person icon, name, "Posted: ...", description, and a "more" icon.
class NotificationWidget extends StatelessWidget {
  final String userName;
  final String postTitle;
  final String description;
  final String? avatarPath; // profile picture

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.postTitle,
    required this.description,
    this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserAvatar(
                name: userName,
                imagePath: avatarPath,
                radius: ScreenUtil().setSp(20),
                backgroundColor: fbDarkPrimary,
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
                  ],
                ),
              ),
              const Icon(Icons.more_horiz, color: Colors.white70),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
