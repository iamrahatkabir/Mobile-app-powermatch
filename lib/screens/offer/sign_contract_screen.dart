import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/contract_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../walkthrough/walkthrough.dart';
import 'widgets/offer_widgets.dart';

/// Step 3 of 4 — "Sign contract" (Figma 15725:55634).
/// Shows the skeleton (Figma 15887:9714) while the contract "loads".
class SignContractScreen extends StatefulWidget {
  const SignContractScreen({super.key, this.stayLoading = false});

  /// Route argument that keeps the skeleton on screen (for reviewing the loading state).
  static const loadingArg = 'sign-contract-loading';

  final bool stayLoading;

  @override
  State<SignContractScreen> createState() => _SignContractScreenState();
}

class _SignContractScreenState extends State<SignContractScreen> {
  bool _loading = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (!widget.stayLoading) {
      _timer = Timer(const Duration(milliseconds: 1200), () => setState(() => _loading = false));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        extendBody: true,
        bottomNavigationBar: OfferBottomAction(
          solid: _loading,
          child: WalkTarget(
            step: WalkStep.signContract,
            enabled: !_loading,
            child: PmPillButton(
              label: 'Sign Contract',
              onPressed: _loading ? null : () => Navigator.of(context).pushNamed(AppRoutes.hired),
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OfferTopBar(
              title: 'Sign contract',
              trailing: _loading ? null : const OfferTopBarButton(icon: PmIcons.download),
            ),
            const OfferStepper(label: 'Sign Contract', step: 3),
            Expanded(child: _loading ? const _Skeleton() : const _Contract()),
          ],
        ),
      ),
    );
  }
}

/// Grey placeholder bars (every 5th one shorter).
class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (var i = 0; i < 15; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: i % 5 == 0 ? 208 : double.infinity,
              height: 24,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Contract extends StatelessWidget {
  const _Contract();

  @override
  Widget build(BuildContext context) {
    return ListView(
      // Figma: Main pt16/pb24 + Document p16; extra room for the floating button.
      padding: const EdgeInsets.fromLTRB(16, 16 + 16, 16, 24 + 16 + 80),
      children: [
        Text(
          ContractMock.title,
          textAlign: TextAlign.center,
          style: AppTextStyles.textXlMedium.copyWith(color: AppColors.grey800),
        ),
        for (final s in ContractMock.sections) ...[
          const SizedBox(height: 32),
          _Section(section: s),
        ],
        const SizedBox(height: 32),
        for (final sig in ContractMock.signatures) ...[
          _SignatureCard(signature: sig),
          const SizedBox(height: 24),
        ],
        const Center(child: _SignedSeal()),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.section});

  final ContractSection section;

  @override
  Widget build(BuildContext context) {
    final head = AppTextStyles.textSmSemibold.copyWith(color: AppColors.grey800);
    final body = AppTextStyles.textSmRegular.copyWith(color: AppColors.grey500);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(section.title, style: AppTextStyles.textMdSemibold.copyWith(color: AppColors.grey800)),
        for (final c in section.clauses) ...[
          const SizedBox(height: 12),
          Text(c.title, style: head),
          const SizedBox(height: 8),
          Text(c.body, style: body),
          if (c.bullets != null) ...[
            const SizedBox(height: 14),
            for (final b in c.bullets!)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 21,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: Text('•', style: body),
                    ),
                  ),
                  Expanded(child: Text(b, style: body)),
                ],
              ),
          ],
          if (c.after != null) ...[const SizedBox(height: 14), Text(c.after!, style: body)],
        ],
      ],
    );
  }
}

/// "Company" / "Candidate" signature card.
class _SignatureCard extends StatelessWidget {
  const _SignatureCard({required this.signature});

  final ContractSignature signature;

  @override
  Widget build(BuildContext context) {
    final s = signature;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
              color: AppColors.grey50,
              border: Border(bottom: BorderSide(color: AppColors.grey200)),
            ),
            child: Text(
              s.party,
              style: AppTextStyles.textSmRegular.copyWith(color: AppColors.grey800),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(s.name, textAlign: TextAlign.center, style: AppTextStyles.signature),
                const SizedBox(height: 16),
                _KeyValue(s.nameLabel, s.name),
                const SizedBox(height: 16),
                _KeyValue('Date & Time', s.dateTime),
                const SizedBox(height: 16),
                _KeyValue('IP Address', s.ipAddress),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValue extends StatelessWidget {
  const _KeyValue(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: AppTextStyles.textXsRegular.copyWith(color: AppColors.grey500)),
        ),
        Text(value, style: AppTextStyles.textXsMedium.copyWith(color: AppColors.grey800)),
      ],
    );
  }
}

/// Green round "CONTRACT SIGNED" stamp: solid 2px ring + dashed 1.2px inner ring.
class _SignedSeal extends StatelessWidget {
  const _SignedSeal();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3), // 5 minus 2px stroke
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.success600, width: 2),
        borderRadius: BorderRadius.circular(99),
      ),
      child: CustomPaint(
        painter: const _DashedStadiumPainter(color: AppColors.success600, strokeWidth: 1.2),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'CONTRACT\nSIGNED',
            textAlign: TextAlign.center,
            style: AppTextStyles.textSmMedium.copyWith(color: AppColors.success600),
          ),
        ),
      ),
    );
  }
}

class _DashedStadiumPainter extends CustomPainter {
  const _DashedStadiumPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final inset = strokeWidth / 2;
    final rect = Rect.fromLTWH(inset, inset, size.width - strokeWidth, size.height - strokeWidth);
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(100)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    const dash = 4.0;
    const gap = 3.0;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += dash + gap) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedStadiumPainter old) =>
      old.color != color || old.strokeWidth != strokeWidth;
}
