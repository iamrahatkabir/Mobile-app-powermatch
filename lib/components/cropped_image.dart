import 'package:material_ui/material_ui.dart';

/// Shows a cropped part of an image, exactly like a Figma image crop.
/// Values are fractions of the box size (e.g. Figma `left: -170%` → left: -1.70).
class CroppedImage extends StatelessWidget {
  const CroppedImage({
    super.key,
    required this.asset,
    required this.width,
    required this.height,
    required this.left,
    required this.top,
    required this.scaleWidth,
    required this.scaleHeight,
  });

  final String asset;
  final double width;
  final double height;
  final double left;
  final double top;
  final double scaleWidth;
  final double scaleHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: 0,
          minHeight: 0,
          maxWidth: double.infinity,
          maxHeight: double.infinity,
          child: Transform.translate(
            offset: Offset(width * left, height * top),
            child: Image.asset(
              asset,
              width: width * scaleWidth,
              height: height * scaleHeight,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );
  }
}
