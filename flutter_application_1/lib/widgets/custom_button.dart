import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

/// Reusable button from the Lab 3 snippet.
///
/// buttonType 'outlined' -> OutlinedButton, anything else -> ElevatedButton.
class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    this.backgroundColor, // added: fill color for the elevated button
    this.icon, // added: optional icon before the label
    required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final Color? backgroundColor;
  final IconData? icon;
  final Function() onPressed;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  Widget _label() {
    final text = CustomText(
      text: widget.buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: widget.fontColor,
      fontWeight: FontWeight.w600,
    );
    if (widget.icon == null) return text;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(widget.icon, size: ScreenUtil().setSp(14), color: widget.fontColor),
        SizedBox(width: ScreenUtil().setWidth(5)),
        text,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // The snippet had `widget.buttonType == widget.buttonType.toLowerCase();`
    // which only compares and does nothing. Store the lowercase value instead.
    final type = widget.buttonType.toLowerCase();

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(30),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: widget.outlineColor),
        ),
        child: _label(),
      );
    } else {
      return ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.backgroundColor,
          // Same padding as the outlined button so both are the same size.
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(30),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: _label(),
      );
    }
  }
}
