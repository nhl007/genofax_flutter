import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';

import '../model/question_module_item.dart';

class QuestionCategoryItemWidget extends StatelessWidget {
  QuestionModuleItem questionModuleItem;
  VoidCallback onClicked;

  QuestionCategoryItemWidget({Key? key, required this.questionModuleItem, required this.onClicked}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 2,
          horizontal: MyTheme.marginRegular,
        ),
        child: Card(
          color: MyTheme.white,
          elevation: 3,
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginMedium),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        questionModuleItem.name,
                        style: textStyleTitle,
                      ),
                      Text(
                        questionModuleItem.shortDetails,
                        style: textStyleRegular,
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Text(
                        "${(questionModuleItem.questionsCount * 0.35).toInt() - 1}-${(questionModuleItem.questionsCount * 0.35).toInt() + 1} min",
                        style: textStyleRegular.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: MyTheme.marginExtraSmall,
                ),
                Visibility(
                  visible: questionModuleItem.is_answered,
                  child: Image.asset(
                    "assets/icons/ic_check_badge.png",
                    width: 20,
                    height: 20,
                    color: MyTheme.colorPrimary,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: MyTheme.colorTextDark,
                  size: 16,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
