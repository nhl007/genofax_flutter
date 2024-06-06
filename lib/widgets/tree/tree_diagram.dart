import 'package:flutter/material.dart';
import 'package:genofax_flutter/widgets/tree/tree_node.dart';

import '../../my_theme.dart';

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
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 90,
              child: Center(
                child: Image.asset(
                  "assets/images/background_tree.png",
                  height: 110,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 53,
              child: Container(
                constraints: const BoxConstraints(
                  minWidth: 110.0,
                ),
                child: TreeNode(
                  text: parentText,
                  color: MyTheme.colorHigh,
                ),
              ),
            ),
            Positioned(
              right: 50,
              top: 0,
              child: TreeNode(
                text: child1Text,
                color: MyTheme.colorLow,
              ),
            ),
            Positioned(
              right: 25,
              top: 50,
              child: TreeNode(
                text: child2Text,
                color: MyTheme.colorAverage,
              ),
            ),
            Positioned(
              right: 0,
              top: 100,
              child: TreeNode(
                text: child3Text,
                color: Colors.teal[800]!,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
