import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

/// One row in the About tab: an icon, a heading (e.g. "Work"),
/// the main info, and an optional description.
class CustomInfo extends StatelessWidget {
  final IconData icon;
  final String name;
  final String post;
  final String? description;

  const CustomInfo({
    super.key,
    required this.icon,
    required this.name,
    required this.post,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(18),
            backgroundColor: fbLightPrimary,
            child: Icon(icon, color: fbPrimary, size: ScreenUtil().setSp(18)),
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(15),
                  color: fbTextColorWhite,
                  fontWeight: FontWeight.bold,
                ),
                if (description != null && description!.trim().isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: description!,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.white70,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
