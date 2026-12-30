import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../app_routes.dart';
import '../components/pm_icon.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import 'design_categories.dart';
import 'version_url/version_url.dart';

/// PROTOTYPE ONLY — landing page of the prototype: all designs by category
/// (same look as the web Design Lab). A card opens its design; the back arrow in
/// the version panel returns here.
/// Developers: remove this wrapper in main.dart for the real app.
class DesignLanding extends StatelessWidget {
  const DesignLanding({super.key, required this.child});

  final Widget child;

  /// Is the landing page showing? Set on launch in main.dart.
  static final visible = ValueNotifier<bool>(false);

  /// Back to the landing page. Also ends the tutorial and closes open sheets.
  static void show() {
    openRoute(AppRoutes.login);
    currentDesign.value = null;
    clearVersionInUrl();
    visible.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: visible,
      // The app stays alive underneath, so a card can navigate in it.
      builder: (context, showing, _) => Stack(
        fit: StackFit.expand,
        children: [
          Offstage(
            offstage: showing,
            child: TickerMode(enabled: !showing, child: child),
          ),
          if (showing) const _LandingPage(),
        ],
      ),
    );
  }
}

class _LandingPage extends StatelessWidget {
  const _LandingPage();

  static const _maxWidth = 1024.0;
  static const _twoColumns = 640.0;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= _twoColumns;
    return Material(
      color: AppColors.grey50,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              padding: EdgeInsets.symmetric(
                horizontal: wide ? AppSpacing.xl : AppSpacing.md,
                vertical: 40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset('assets/images/brand/powermatch_logo.svg', height: 16),
                      const SizedBox(width: 12),
                      Text(
                        'Mobile App',
                        style: AppTextStyles.textSmMedium.copyWith(color: AppColors.grey500),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  for (final (i, category) in designCategories.indexed) ...[
                    if (i > 0) const SizedBox(height: 40),
                    _CategorySection(category: category, columns: wide ? 2 : 1),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Category title with its count, then the design cards.
class _CategorySection extends StatelessWidget {
  const _CategorySection({required this.category, required this.columns});

  final DesignCategory category;
  final int columns;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final designs = category.designs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            text: category.title,
            style: AppTextStyles.textSmSemibold.copyWith(color: AppColors.grey700),
            children: [
              TextSpan(
                text: ' (${designs.length})',
                style: AppTextStyles.textSmRegular.copyWith(color: AppColors.grey500),
              ),
            ],
          ),
        ),
        for (var row = 0; row < designs.length; row += columns) ...[
          const SizedBox(height: _gap),
          Row(
            children: [
              for (var col = 0; col < columns; col++) ...[
                if (col > 0) const SizedBox(width: _gap),
                Expanded(
                  child: row + col < designs.length
                      ? _DesignCard(design: designs[row + col])
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _DesignCard extends StatefulWidget {
  const _DesignCard({required this.design});

  final Design design;

  @override
  State<_DesignCard> createState() => _DesignCardState();
}

class _DesignCardState extends State<_DesignCard> {
  var _hovered = false;

  void _open() {
    widget.design.openVersion(0);
    DesignLanding.visible.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: _open,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: AppSpacing.md),
            decoration: BoxDecoration(
              color: _hovered ? AppColors.grey50 : AppColors.white,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.grey200),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.design.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.textMdSemibold.copyWith(color: AppColors.grey900),
                  ),
                ),
                const SizedBox(width: 12),
                const PmIcon(PmIcons.arrowIcon, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
