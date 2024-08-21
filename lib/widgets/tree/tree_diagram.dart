import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/tree/tree_node.dart';

class TreeDiagram extends StatelessWidget {
  final String parentText;
  final String child1Text;
  final String child2Text;
  final String child3Text;

  const TreeDiagram(
      {super.key, required this.parentText, required this.child1Text, required this.child2Text, required this.child3Text});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return CustomCard(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: TreeNode(
              text: parentText,
              color: colorScheme.colorTertiary,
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
              color: colorScheme.colorTextFocus,
            ),
          ),
          Positioned(
            left: 50,
            top: 83,
            child: TreeNode(
              text: child2Text,
              color: colorScheme.colorTextFocus,
            ),
          ),
          Positioned(
            left: 50,
            top: 125,
            child: TreeNode(
              text: child3Text,
              color: colorScheme.colorTextFocus,
            ),
          ),
        ],
      ),
    );
  }
}
