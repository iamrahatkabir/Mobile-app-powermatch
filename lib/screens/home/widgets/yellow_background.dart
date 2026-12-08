import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Curved yellow header background + soft circle (Figma: "BG").
/// Shifted so the curve sits the same distance below the header as in Figma,
/// whatever the device's real status bar height is.
class YellowBackground extends StatelessWidget {
  const YellowBackground({
    super.key,
    required this.asset,
    required this.colorHeight,
    required this.designHeaderTop,
  });

  /// Yellow shape SVG from Figma.
  final String asset;

  /// Height of the yellow shape in the design.
  final double colorHeight;

  /// Y position where the header ("Acc") starts in the Figma frame.
  final double designHeaderTop;

  @override
  Widget build(BuildContext context) {
    final shift = MediaQuery.paddingOf(context).top - designHeaderTop;
    return Transform.translate(
      offset: Offset(0, shift),
      child: SizedBox(
        width: double.infinity,
        height: colorHeight,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(child: SvgPicture.asset(asset, fit: BoxFit.fill)),
            Positioned(
              top: -76,
              right: -33,
              child: SvgPicture.asset(
                'assets/images/home/bg_ellipse.svg',
                width: 161,
                height: 161,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
