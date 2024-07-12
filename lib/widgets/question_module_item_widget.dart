import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/question_module_item.dart';

class QuestionModuleItemWidget extends StatelessWidget {
  QuestionModuleItem questionModuleItem;
  VoidCallback onClicked;

  QuestionModuleItemWidget({
    Key? key,
    required this.questionModuleItem,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Container(
        margin: EdgeInsets.only(
          bottom: MyTheme.marginMedium,
        ),
        child: CustomCard(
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
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      questionModuleItem.details,
                      style: textStyleExtraSmall,
                    )
                  ],
                ),
              ),
              SizedBox(
                width: MyTheme.marginSmall,
              ),
              Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: MyTheme.colorAverage,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  questionModuleItem.is_answered
                      ? Icons.check
                      : Icons.arrow_forward_ios,
                  size: 16,
                  color: MyTheme.white,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
