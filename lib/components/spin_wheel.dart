import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'cropped_image.dart';

/// Prize wheel from Figma ("Spin wheel").
/// [locked] = grey wheel with lock + pin (Figma 24561:83101).
/// [prize] = big wheel in the spin popup: "SPIN" centre + orange pin (Figma 24572:2200).
/// Otherwise the small banner wheel (24561:82701).
/// Drawn at the Figma 120px size and scaled to [size].
class SpinWheel extends StatelessWidget {
  const SpinWheel({
    super.key,
    this.size = 120,
    this.locked = false,
    this.prize = false,
    this.rotation = 0,
    this.onSpin,
  });

  final double size;
  final bool locked;
  final bool prize;

  /// Wheel turn in radians, clockwise (the pin and centre stay still).
  final double rotation;

  /// Tap on the "SPIN" centre ([prize] wheel only).
  final VoidCallback? onSpin;

  /// Segment angles, clockwise from the pin (top), each 45° wide, in [_labels] order.
  /// "50 PP" spans 0–45°.
  static const fiftyPointsCenterDegrees = 22.5;

  static const _design = 120.0;
  static const _box = 116.571; // wedge area (Figma "Icon")
  static const _base = 'assets/images/spin';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: FittedBox(
        child: SizedBox(
          width: _design,
          height: _design,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: _design,
                height: _design,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.black, width: 2.571),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4.286),
                      blurRadius: 6.429,
                      spreadRadius: -1.286,
                    ),
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 1.714),
                      blurRadius: 2.571,
                      spreadRadius: -1.714,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: OverflowBox(
                    maxWidth: _box,
                    maxHeight: _box,
                    child: SizedBox(
                      width: _box,
                      height: _box,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: Transform.rotate(
                              angle: rotation,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  for (var i = 0; i < 8; i++) _wedge(i),
                                  for (final label
                                      in locked
                                          ? _lockedLabels
                                          : prize
                                          ? _prizeLabels
                                          : _labels)
                                    _label(label),
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: locked
                                ? const _LockedCenter()
                                : prize
                                ? _SpinCenter(onTap: onSpin)
                                : const _LogoCenter(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (locked || prize)
                // Figma "switch" pin: 8.929×12.857 at top −5.52 (100px wheel) → ×1.2.
                Positioned(
                  top: -6.62,
                  left: (_design - 10.71) / 2,
                  child: SvgPicture.asset(
                    '$_base/${prize ? 'pin_orange' : 'pin'}.svg',
                    width: 10.71,
                    height: 15.43,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Each wedge: Figma rect (left, top, right, bottom as fractions of the box)
  /// + the SVG's overflow insets (top, right, bottom, left as fractions of that rect).
  static const _wedgeRects = [
    ([0.5, 0.5, 0.0, 0.1464], [0.0088, 0.0062, 0.0125, 0.0151]),
    ([0.5, 0.5, 0.1464, 0.0], [0.0151, 0.0125, 0.0062, 0.0088]),
    ([0.1464, 0.5, 0.5, 0.0], [0.0151, 0.0088, 0.0062, 0.0125]),
    ([0.0, 0.5, 0.5, 0.1464], [0.0088, 0.0151, 0.0125, 0.0063]),
    ([0.0, 0.1464, 0.5, 0.5], [0.0125, 0.0151, 0.0088, 0.0063]),
    ([0.1464, 0.0, 0.5, 0.5], [0.0063, 0.0088, 0.0151, 0.0125]),
    ([0.5, 0.0, 0.1464, 0.5], [0.0063, 0.0125, 0.0151, 0.0088]),
    ([0.5, 0.1464, 0.0, 0.5], [0.0125, 0.0062, 0.0088, 0.0151]),
  ];

  Widget _wedge(int i) {
    final (r, o) = _wedgeRects[i];
    final w = _box * (1 - r[0] - r[2]);
    final h = _box * (1 - r[1] - r[3]);
    return Positioned(
      left: _box * r[0] - w * o[3],
      top: _box * r[1] - h * o[0],
      width: w * (1 + o[1] + o[3]),
      height: h * (1 + o[0] + o[2]),
      child: SvgPicture.asset(
        '$_base/${locked ? 'wedge_off' : 'wedge'}_${i + 1}.svg',
        fit: BoxFit.fill,
      ),
    );
  }

  Widget _label(_WheelLabel l) {
    final color = locked ? AppColors.grey500 : AppColors.black;
    final small = GoogleFonts.inter(fontSize: 5.143, height: 1.4, color: color);
    final Widget top = l.points != null
        ? Text(
            l.points!,
            style: GoogleFonts.inter(
              fontSize: 11.143,
              fontWeight: FontWeight.w700,
              height: 1,
              color: color,
            ),
          )
        : _grey(l.image!);
    return Positioned(
      left: _box / 2 + l.dx,
      top: _box / 2 + l.dy,
      child: FractionalTranslation(
        translation: const Offset(-0.5, -0.5),
        child: Transform.rotate(
          angle: l.degrees * math.pi / 180,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              top,
              const SizedBox(height: 0.857),
              Text(l.points != null ? 'PP' : l.text!, style: small),
            ],
          ),
        ),
      ),
    );
  }

  /// Locked wheel shows its pictures in grey (Figma: luminosity blend).
  Widget _grey(Widget child) => locked
      ? ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.2126, 0.7152, 0.0722, 0, 0, //
            0.2126, 0.7152, 0.0722, 0, 0,
            0.2126, 0.7152, 0.0722, 0, 0,
            0, 0, 0, 1, 0,
          ]),
          child: child,
        )
      : child;

  static Widget _img(String name, [double w = 13.714, double h = 13.714]) =>
      Image.asset('$_base/$name', width: w, height: h, fit: BoxFit.fill);

  // Label centre offsets from the wheel centre + rotation (Figma).
  static final _labels = [
    const _WheelLabel(37.76, 14.76, 105, points: '150'),
    _WheelLabel(
      16.38,
      37.42,
      150,
      image: _img('emoji_sad.png'),
      text: 'Nothing',
    ),
    const _WheelLabel(-14.76, 37.75, -150, points: '10'),
    _WheelLabel(
      -37.11,
      16.25,
      -120,
      image: _img('emoji_games.png'),
      text: 'Games',
    ),
    const _WheelLabel(-37.85, -14.8, -75, points: '80'),
    _WheelLabel(
      -16.38,
      -37.42,
      -30,
      image: _img('emoji_boots.png'),
      text: 'Boots',
    ),
    const _WheelLabel(14.77, -37.78, 15, points: '50'),
    _WheelLabel(
      36.39,
      -14.84,
      67,
      image: _img('emoji_vacation.png'),
      text: 'Vacation',
    ),
  ];

  /// Big popup wheel (Figma 24572:2200): PS 5 and Boot pictures in colour.
  static final _prizeLabels = [
    const _WheelLabel(37.76, 14.76, 105, points: '150'),
    _WheelLabel(
      16.38,
      37.42,
      150,
      image: _img('emoji_sad_64.png'),
      text: 'Nothing',
    ),
    const _WheelLabel(-14.76, 37.75, -150, points: '10'),
    const _WheelLabel(
      -37.11,
      16.25,
      -120,
      image: CroppedImage(
        asset: '$_base/off_ps5.png',
        width: 19.78,
        height: 13.71,
        left: -0.0576,
        top: -0.3044,
        scaleWidth: 1.1161,
        scaleHeight: 1.6101,
      ),
      text: 'PS 5',
    ),
    const _WheelLabel(-37.85, -14.8, -75, points: '80'),
    const _WheelLabel(
      -16.38,
      -37.42,
      -30,
      image: CroppedImage(
        asset: '$_base/off_boots.png',
        width: 15.86,
        height: 13.71,
        left: -0.2175,
        top: -0.3547,
        scaleWidth: 1.4035,
        scaleHeight: 1.6371,
      ),
      text: 'Boot',
    ),
    const _WheelLabel(14.77, -37.78, 15, points: '50'),
    _WheelLabel(
      36.39,
      -14.84,
      67,
      image: _img('emoji_vacation_64.png'),
      text: 'Vacation',
    ),
  ];

  static final _lockedLabels = [
    const _WheelLabel(37.76, 14.76, 105, points: '150'),
    _WheelLabel(16.38, 37.42, 150, image: _img('off_sad.png'), text: 'Nothing'),
    const _WheelLabel(-14.76, 37.75, -150, points: '10'),
    _WheelLabel(
      -37.11,
      16.25,
      -120,
      // Figma crop of the PS5 controller (16.487×11.429 at 100px → ×1.2).
      image: const CroppedImage(
        asset: '$_base/off_ps5.png',
        width: 19.78,
        height: 13.71,
        left: -0.0576,
        top: -0.3044,
        scaleWidth: 1.1161,
        scaleHeight: 1.6101,
      ),
      text: 'PS 5',
    ),
    const _WheelLabel(-37.85, -14.8, -75, points: '80'),
    _WheelLabel(
      -16.38,
      -37.42,
      -30,
      image: const CroppedImage(
        asset: '$_base/off_boots.png',
        width: 15.86,
        height: 13.6,
        left: -0.2175,
        top: -0.3547,
        scaleWidth: 1.4035,
        scaleHeight: 1.6371,
      ),
      text: 'Boots',
    ),
    const _WheelLabel(14.77, -37.78, 15, points: '50'),
    _WheelLabel(
      36.39,
      -14.84,
      67,
      image: _img('off_vacation.png'),
      text: 'Vacation',
    ),
  ];
}

class _WheelLabel {
  const _WheelLabel(
    this.dx,
    this.dy,
    this.degrees, {
    this.points,
    this.image,
    this.text,
  });

  final double dx;
  final double dy;
  final double degrees;
  final String? points;
  final Widget? image;
  final String? text;
}

/// Orange gradient button with the PowerMatch logomark.
class _LogoCenter extends StatelessWidget {
  const _LogoCenter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2.143),
        gradient: _cssGradient(
          140.28,
          const [Color(0xFFDC6803), Color(0xFFFFD561)],
          const [0.227, 0.675],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4DDC6803),
            offset: Offset(0, 3),
            blurRadius: 3,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        'assets/images/spin/logomark.svg',
        width: 16,
        height: 16,
      ),
    );
  }
}

/// Orange "SPIN" button in the middle of the popup wheel (Figma: "This is also Spin CTA").
/// Figma 70px at 280 → 30px at 120.
class _SpinCenter extends StatelessWidget {
  const _SpinCenter({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 2.143),
          gradient: _cssGradient(
            140.28,
            const [Color(0xFFDC6803), Color(0xFFFFD561)],
            const [0.227, 0.675],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4DDC6803),
              offset: Offset(0, 3),
              blurRadius: 3,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          'SPIN',
          style: GoogleFonts.inter(
            fontSize: 7.71,
            fontWeight: FontWeight.w700,
            color: AppColors.grey800,
          ),
        ),
      ),
    );
  }
}

/// Grey "SPIN" button covered by a white lock circle (values ×1.2 from the 100px Figma wheel).
class _LockedCenter extends StatelessWidget {
  const _LockedCenter();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 2.143),
            gradient: _cssGradient(
              144.57,
              const [Color(0xFF676461), Color(0xFFDAD8D3)],
              const [0.21, 0.694],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4D7C7875),
                offset: Offset(0, 3),
                blurRadius: 3,
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'SPIN',
            style: GoogleFonts.inter(
              fontSize: 7.71,
              fontWeight: FontWeight.w700,
              color: AppColors.grey600,
            ),
          ),
        ),
        Container(
          width: 43.2,
          height: 43.2,
          decoration: const BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/images/spin/lock.svg',
            width: 24,
            height: 24,
          ),
        ),
      ],
    );
  }
}

/// CSS `linear-gradient(<deg>)` on a square box.
LinearGradient _cssGradient(
  double degrees,
  List<Color> colors,
  List<double> stops,
) {
  final rad = degrees * math.pi / 180;
  final dir = Alignment(math.sin(rad), -math.cos(rad));
  return LinearGradient(begin: -dir, end: dir, colors: colors, stops: stops);
}
