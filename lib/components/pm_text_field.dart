import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pm_icon.dart';

/// PowerMatch text field (Figma: "Input / Textbox") built on shadcn's ShadInput.
/// Leading icon switches to its darker version once the field has text.
class PmTextField extends StatefulWidget {
  const PmTextField({
    super.key,
    required this.controller,
    required this.placeholder,
    required this.icon,
    required this.iconFilled,
    this.isPassword = false,
    this.keyboardType,
    this.autofillHints,
  });

  final TextEditingController controller;
  final String placeholder;
  final String icon;
  final String iconFilled;
  final bool isPassword;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;

  @override
  State<PmTextField> createState() => _PmTextFieldState();
}

class _PmTextFieldState extends State<PmTextField> {
  bool _obscured = true;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final hasText = widget.controller.text.isNotEmpty;
    final border = ShadBorder.all(color: AppColors.grey200, radius: BorderRadius.circular(8));
    final hidden = widget.isPassword && _obscured;

    return ShadInput(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      autofillHints: widget.autofillHints,
      obscureText: hidden,
      // Figma shows 8px dots, 8px apart.
      obscuringCharacter: '●',
      style: hidden
          ? AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey900, letterSpacing: 2.5)
          : AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey900),
      placeholder: Text(widget.placeholder),
      placeholderStyle: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey500),
      // Figma 12/11/10/11 with an inside 1px stroke → minus 1px for Flutter's border.
      padding: const EdgeInsets.fromLTRB(11, 10, 9, 10),
      gap: 12,
      decoration: ShadDecoration(
        color: AppColors.white,
        border: border,
        focusedBorder: border,
        disableSecondaryBorder: true,
      ),
      leading: PmIcon(hasText ? widget.iconFilled : widget.icon, size: 24),
      trailing: widget.isPassword
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _obscured = !_obscured),
              child: PmIcon(hidden && hasText ? PmIcons.eyeSlash : PmIcons.eye, size: 24),
            )
          : null,
    );
  }
}
