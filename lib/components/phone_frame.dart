import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Web prototype only: on wide screens (desktop), shows the app inside a
/// phone-sized frame. On phones / Android it does nothing.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  final Widget child;

  static const Size _phoneSize = Size(390, 844);
  static const double _bezel = 10;
  static const double _breakpoint = 600;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (!kIsWeb || media.size.width < _breakpoint) return child;

    final theme = ShadTheme.of(context);
    final scale = ((media.size.height - 48) / (_phoneSize.height + _bezel * 2)).clamp(0.5, 1.0);

    return ColoredBox(
      color: theme.colorScheme.muted,
      // Short windows (laptops): shrink the whole phone. FittedBox lays it out at full
      // size first, so the app is never squeezed or cropped (looked "zoomed in").
      child: Center(
        child: SizedBox(
          width: (_phoneSize.width + _bezel * 2) * scale,
          height: (_phoneSize.height + _bezel * 2) * scale,
          child: FittedBox(
            child: Container(
              width: _phoneSize.width + _bezel * 2,
              height: _phoneSize.height + _bezel * 2,
              padding: const EdgeInsets.all(_bezel),
              decoration: BoxDecoration(
                color: theme.colorScheme.foreground,
                borderRadius: BorderRadius.circular(48),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(38),
                child: MediaQuery(
                  data: media.copyWith(
                    size: _phoneSize,
                    padding: const EdgeInsets.only(top: 24),
                    viewPadding: const EdgeInsets.only(top: 24),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
