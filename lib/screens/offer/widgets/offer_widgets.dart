import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../data/mock/job_details_mock.dart';
import '../../../data/mock/offer_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../jobs/widgets/job_details_widgets.dart';

/// White top bar: back button + title (+ optional right button).
class OfferTopBar extends StatelessWidget {
  const OfferTopBar({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).maybePop(),
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: PmIcon(PmIcons.back, size: 20)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: AppTextStyles.bodyLargeSemiBold)),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}

/// Yellow 40px square button in the top bar (Figma: "_Nav item button", download).
class OfferTopBarButton extends StatelessWidget {
  const OfferTopBarButton({super.key, required this.icon, this.onTap});

  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary600,
          borderRadius: BorderRadius.circular(6),
        ),
        child: PmIcon(icon, size: 20),
      ),
    );
  }
}

/// "View Offer · STEP 1 OF 4" + 4 progress bars (done green, current yellow, rest grey).
class OfferStepper extends StatelessWidget {
  const OfferStepper({super.key, required this.label, required this.step});

  static const total = 4;

  final String label;

  /// 1-based current step.
  final int step;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16), // 17 bottom incl. 1px stroke
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.grey200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey900),
                ),
              ),
              Text(
                'STEP $step OF $total',
                style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey400),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 1; i <= total; i++) ...[
                if (i > 1) const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: i < step
                          ? AppColors.success600
                          : i == step
                          ? AppColors.primary600
                          : AppColors.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Centered H4 title + grey subtitle (Figma: "Welcome Message").
class OfferWelcome extends StatelessWidget {
  const OfferWelcome({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Column(
        children: [
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.headingH4),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey600),
          ),
        ],
      ),
    );
  }
}

/// Bottom area: white-fading gradient + content (button or note). Floats over the page.
class OfferBottomAction extends StatelessWidget {
  const OfferBottomAction({super.key, required this.child, this.solid = false});

  final Widget child;

  /// Loading state uses a plain white background instead of the gradient.
  final bool solid;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: solid ? AppColors.white : null,
        gradient: solid
            ? null
            : const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00FFFFFF), AppColors.white],
              ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );
  }
}

/// Grey note box, e.g. "Please contact PowerMatch to accept this offer."
class OfferNote extends StatelessWidget {
  const OfferNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: AppColors.grey50, borderRadius: BorderRadius.circular(8)),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
      ),
    );
  }
}

/// White rows, each with a grey bottom line (Figma rows use border-b).
class LinedRows extends StatelessWidget {
  const LinedRows({super.key, required this.children, this.lastLine = true});

  final List<Widget> children;

  /// Whether the last row also gets a bottom line.
  final bool lastLine;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          child,
          if (lastLine || i < children.length - 1)
            const Divider(height: 1, thickness: 1, color: AppColors.grey200),
        ],
      ],
    );
  }
}

/// Job location row with "Open in Maps ↗" and the commute map (Figma: Hours Input Container + map).
class JobLocationRow extends StatelessWidget {
  const JobLocationRow({super.key, this.info = OfferMock.location});

  final DetailInfo info;

  @override
  Widget build(BuildContext context) {
    return DetailInfoRow(info: info, footer: const OpenInMapsLink(), bottom: const CommuteMap());
  }
}

/// Blue "Open in Maps ↗" link (no action in the prototype).
class OpenInMapsLink extends StatelessWidget {
  const OpenInMapsLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Open in Maps',
          style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.blueDark),
        ),
        const PmIcon(PmIcons.arrowTopRight, size: 16),
      ],
    );
  }
}

/// Contact person row: name + phone with a call icon.
class ContactPersonRow extends StatelessWidget {
  const ContactPersonRow({super.key});

  @override
  Widget build(BuildContext context) {
    return DetailInfoRow(
      info: const DetailInfo(
        icon: PmIcons.user,
        label: 'Contact Person',
        value: OfferMock.contactPerson,
      ),
      footer: Row(
        children: [
          const PmIcon(PmIcons.callCalling, size: 14),
          const SizedBox(width: 4),
          Text(
            OfferMock.contactPhone,
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
          ),
        ],
      ),
    );
  }
}

/// Map preview with Home → Work address route and travel-time tooltip (Figma: "Background+Border").
class CommuteMap extends StatelessWidget {
  const CommuteMap({super.key});

  static const _base = 'assets/images/offer';

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 152,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.white),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            final h = c.maxHeight;
            return Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                // Map image 623×430, centred, 9px lower.
                Positioned(
                  left: (w - 623) / 2,
                  top: (h - 430) / 2 + 9,
                  width: 623,
                  height: 430,
                  child: Image.asset('$_base/map.png', fit: BoxFit.cover),
                ),
                Positioned(
                  left: (w - 272) / 2 - 0.5,
                  top: 44,
                  width: 272,
                  height: 60,
                  child: const _MapObjects(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MapObjects extends StatelessWidget {
  const _MapObjects();

  static const _base = CommuteMap._base;

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.bodySmallRegular.copyWith(color: AppColors.white);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 26,
          top: 35 - 0.48,
          child: SvgPicture.asset('$_base/destination_line.svg', width: 199.171, height: 22.4802),
        ),
        // Pins are centred on their Figma centre x (Work 178+94/2, Home 54/2) and hug their label,
        // so a slightly wider web font never wraps or clips the text.
        Positioned(
          left: 178 + 47 - _Pin.boxWidth / 2,
          top: 15,
          width: _Pin.boxWidth,
          child: _Pin(
            color: AppColors.success500,
            dot: '$_base/dot_work.svg',
            dotTop: 32,
            label: Text('Work address', style: label, maxLines: 1, softWrap: false),
          ),
        ),
        Positioned(
          left: 27 - _Pin.boxWidth / 2,
          top: 0,
          width: _Pin.boxWidth,
          child: _Pin(
            color: AppColors.grey900,
            dot: '$_base/dot_home.svg',
            dotTop: 30,
            label: Text('Home', style: label, maxLines: 1, softWrap: false),
          ),
        ),
        // "13 min by car" tooltip.
        Positioned(
          left: 68,
          top: 20,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.grey900,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(color: Color(0x14101828), offset: Offset(0, 12), blurRadius: 8),
                  ],
                ),
                child: Text(OfferMock.commuteTime, style: label),
              ),
              SizedBox(
                width: 16,
                height: 6,
                child: OverflowBox(
                  alignment: Alignment.bottomCenter,
                  maxHeight: 8.51471,
                  child: SvgPicture.asset('$_base/tooltip_tail.svg', width: 16, height: 8.51471),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 114,
          top: 52,
          child: SvgPicture.asset('$_base/dot_time.svg', width: 8, height: 8),
        ),
      ],
    );
  }
}

/// Label pill + 2×10 stem + dot (Figma: "Home" / "Workplace").
class _Pin extends StatelessWidget {
  const _Pin({
    required this.color,
    required this.dot,
    required this.dotTop,
    required this.label,
  });

  /// Room for the label; the pill itself hugs the text.
  static const boxWidth = 140.0;

  final Color color;
  final String dot;
  final double dotTop;
  final Widget label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // Figma box is 30px tall; the stem hangs below it.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
                  child: label,
                ),
                Container(width: 2, height: 10, color: color),
              ],
            ),
          ),
          Positioned(top: dotTop, child: SvgPicture.asset(dot, width: 8, height: 8)),
        ],
      ),
    );
  }
}
