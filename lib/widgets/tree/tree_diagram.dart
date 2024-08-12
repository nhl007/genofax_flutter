import 'package:flutter/material.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/tree/tree_node.dart';

import '../../theme/style.dart';

class TreeDiagram extends StatelessWidget {
  final String parentText;
  final String child1Text;
  final String child2Text;
  final String child3Text;

  const TreeDiagram(
      {super.key,
      required this.parentText,
      required this.child1Text,
      required this.child2Text,
      required this.child3Text});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: TreeNode(
              text: parentText,
              color: ThemeColors.colorHigh,
            ),
          ),
          Positioned(
            top: 25,
            left: 10,
            child: Center(
              child: Image.asset(
                "assets/images/background_tree.png",
                height: 115,
              ),
            ),
          ),
          Positioned(
            left: 50,
            top: 41,
            child: TreeNode(
              text: child1Text,
              color: ThemeColors.colorAverage,
            ),
          ),
          Positioned(
            left: 50,
            top: 83,
            child: TreeNode(
              text: child2Text,
              color: ThemeColors.colorAverage,
            ),
          ),
          Positioned(
            left: 50,
            top: 125,
            child: TreeNode(
              text: child3Text,
              color: ThemeColors.colorAverage,
            ),
          ),
        ],
      ),
    );
  }
}
