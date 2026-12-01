import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/user_avatar.dart';

/// Profile tab: the user's picture, name and a short bio.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          UserAvatar(
            name: 'Mhark Denver Merete',
            radius: ScreenUtil().setSp(50),
            backgroundColor: fbPrimary,
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          CustomText(
            text: 'Mhark Denver Merete',
            fontSize: ScreenUtil().setSp(22),
            fontWeight: FontWeight.bold,
            color: fbTextColorWhite,
          ),
          SizedBox(height: ScreenUtil().setHeight(4)),
          CustomText(
            text: 'Avengers fan',
            fontSize: ScreenUtil().setSp(14),
            color: Colors.white70,
          ),
        ],
      ),
    );
  }
}
