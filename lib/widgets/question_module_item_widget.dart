import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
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
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onClicked,
      child: Container(
        margin: const EdgeInsets.only(
          bottom: Dimens.marginMedium,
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
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.colorPrimary,
                      ),
                    ),
                    Text(
                      questionModuleItem.details,
                      style: theme.textTheme.bodySmall,
                    )
                  ],
                ),
              ),
              const SizedBox(
                width: Dimens.marginSmall,
              ),
              Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: theme.colorScheme.colorSecondary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  questionModuleItem.is_answered ? Icons.check : Icons.arrow_forward_ios,
                  size: 16,
                  color: theme.colorScheme.colorTextInverse,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
