import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/offer_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../walkthrough/walkthrough.dart';
import 'widgets/offer_widgets.dart';

/// Step 2 of 4 — "Submit Info" (Figma: Blank 15725:54593, Error 15936:4322, Filled 15887:9631).
/// Submit with empty fields shows the Error state; all filled → Sign Contract.
class SubmitInfoScreen extends StatefulWidget {
  const SubmitInfoScreen({super.key, this.prefilled = false});

  /// Route argument that opens the screen with the Figma "Filled" values.
  static const prefilledArg = 'submit-info-prefilled';

  final bool prefilled;

  @override
  State<SubmitInfoScreen> createState() => _SubmitInfoScreenState();
}

class _SubmitInfoScreenState extends State<SubmitInfoScreen> {
  late final _controllers = [
    for (final f in OfferMock.submitFields)
      TextEditingController(
        // Guided tutorial: already filled in.
        text: widget.prefilled || Walkthrough.isActive ? f.filledValue : '',
      ),
  ];
  bool _submitted = false;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (_controllers.every((c) => c.text.trim().isNotEmpty)) {
      Navigator.of(context).pushNamed(AppRoutes.signContract);
    } else {
      setState(() => _submitted = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        extendBody: true,
        bottomNavigationBar: OfferBottomAction(
          child: WalkTarget(
            step: WalkStep.submitInfo,
            child: PmPillButton(
              label: 'Submit',
              trailingIcon: PmIcons.arrowRight20,
              onPressed: _submit,
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const OfferTopBar(title: 'Submit Info'),
            const OfferStepper(label: 'Submit Info', step: 2),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 96),
                children: [
                  const OfferWelcome(
                    title: 'Update Your Information',
                    subtitle:
                        'Please update or review your information to before signing the contract.',
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        for (final (i, f) in OfferMock.submitFields.indexed) ...[
                          if (i > 0) const SizedBox(height: 16),
                          _InfoField(
                            field: f,
                            controller: _controllers[i],
                            showError: _submitted,
                            onChanged: () => setState(() {}),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Label + input (+ "This field is required." when empty after Submit). Figma: "Input field".
class _InfoField extends StatefulWidget {
  const _InfoField({
    required this.field,
    required this.controller,
    required this.showError,
    required this.onChanged,
  });

  final SubmitField field;
  final TextEditingController controller;
  final bool showError;
  final VoidCallback onChanged;

  @override
  State<_InfoField> createState() => _InfoFieldState();
}

class _InfoFieldState extends State<_InfoField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.showError && widget.controller.text.trim().isEmpty;
    final border = ShadBorder.all(
      color: error ? AppColors.error500 : AppColors.grey200,
      radius: BorderRadius.circular(8),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.field.label,
          style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey700),
        ),
        const SizedBox(height: 6),
        // Figma "Focus rings/ring-gray": 4px grey ring around the focused input.
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: _focus.hasFocus && !error
                ? const [BoxShadow(color: Color(0x2498A2B3), spreadRadius: 4)]
                : null,
          ),
          child: ShadInput(
            controller: widget.controller,
            focusNode: _focus,
            onChanged: (_) => widget.onChanged(),
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey900),
            placeholder: Text(widget.field.placeholder),
            placeholderStyle: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey400),
            // Figma 12/10 with a 1px inside stroke → minus 1px.
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
            decoration: ShadDecoration(
              color: AppColors.white,
              border: border,
              focusedBorder: border,
              disableSecondaryBorder: true,
            ),
          ),
        ),
        if (error) ...[
          const SizedBox(height: 6),
          Text(
            'This field is required.',
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.error500),
          ),
        ],
      ],
    );
  }
}
