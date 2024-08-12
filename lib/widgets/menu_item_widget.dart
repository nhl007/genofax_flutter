import 'package:flutter/cupertino.dart';
import 'package:genofax_flutter/theme/style.dart';

class MenuItemWidget extends StatelessWidget {
  String icon;
  String title;
  VoidCallback onClicked;

  MenuItemWidget({
    Key? key,
    required this.icon,
    required this.title,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              icon,
              height: 24,
              width: 24,
            ),
            SizedBox(
              width: ThemeColors.marginRegular,
            ),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: ThemeColors.textSizeRegular,
                  color: ThemeColors.colorTextPrimary,
                ),
              ),
            ),
            Image.asset(
              "assets/icons/ic_arrow_right.png",
              height: 14,
              width: 14,
            )
          ],
        ),
      ),
    );
  }
}
