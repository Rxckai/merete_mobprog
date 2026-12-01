import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

/// One row in the Notifications list:
/// person icon, name, "Posted: ...", description, and a "more" icon.
class NotificationWidget extends StatelessWidget {
  final String userName;
  final String postTitle;
  final String description;

  const NotificationWidget({
    super.key,
    required this.userName,
    required this.postTitle,
    required this.description,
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
              Icon(
                Icons.person,
                size: ScreenUtil().setSp(35),
                color: fbDarkPrimary,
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
                      color: Colors.black,
                    ),
                    CustomText(
                      text: 'Posted: $postTitle',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.black87,
                    ),
                    CustomText(
                      text: description,
                      fontSize: ScreenUtil().setSp(12),
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
