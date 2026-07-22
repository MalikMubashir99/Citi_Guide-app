import 'dart:ui';

import 'package:citi_guide/Constants/constants.dart';
import 'package:flutter/material.dart';

class CityImgCard extends StatelessWidget {
  final double Widthcard;
  final double ImgHeight;
  final double OpacityHeight;
  final double OpacityAboveRemainingHeightForMargin;
  final Widget firstOpacityDivRow;
  final Widget secondOpacityDivRow;
  final String cityImg;

  const CityImgCard({
    super.key,
    required this.Widthcard,
    required this.ImgHeight,
    required this.OpacityHeight,
    required this.firstOpacityDivRow,
    required this.secondOpacityDivRow,
    required this.OpacityAboveRemainingHeightForMargin,
    required this.cityImg,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        color: Colors.transparent,
        elevation: 6,
        shadowColor: Constants.primaryColor.withOpacity(0.15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                cityImg,
                width: Widthcard,
                height: ImgHeight,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: Widthcard,
                  height: ImgHeight,
                  color: Colors.grey.shade300,
                  child: Icon(
                    Icons.image_not_supported_rounded,
                    size: 40,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: EdgeInsets.only(
                  top: OpacityAboveRemainingHeightForMargin,
                ),
                width: Widthcard,
                height: OpacityHeight,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      // ✅ Luxury Theme: Dark Slate with opacity for premium glass effect
                      color: Constants.primaryColor.withOpacity(0.6),
                      child: Column(
                        children: [
                          firstOpacityDivRow,
                          secondOpacityDivRow,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}