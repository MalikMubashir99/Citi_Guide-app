import 'package:citi_guide/Constants/constants.dart';
import 'package:flutter/material.dart';

class TransparentButton extends StatelessWidget {
  final double topBottomPadding;
  final double leftRightPadding;
  final Widget widget_;
  final Function OntapFunction;
  final double topBottomMargin;
  final double leftRightMargin;
  final double OpacitySet; // 0.0 to 1.0 for background opacity

  const TransparentButton({
    super.key,
    required this.topBottomPadding,
    required this.leftRightPadding,
    required this.widget_,
    required this.OntapFunction,
    required this.topBottomMargin,
    required this.leftRightMargin,
    required this.OpacitySet,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        OntapFunction();
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: topBottomMargin,
          horizontal: leftRightMargin,
        ),
        decoration: BoxDecoration(
          // ✅ Glass-morphism or transparent background
          color: OpacitySet > 0
              ? Colors.white.withOpacity(OpacitySet)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(Constants.buttonBorderRadius),
          border: Border.all(
            color: Constants.borderColor,
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: topBottomPadding,
              horizontal: leftRightPadding,
            ),
            child: widget_,
          ),
        ),
      ),
    );
  }
}