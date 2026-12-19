import 'package:flutter/material.dart';

import 'app_button.dart';

/// Checkbox plus a button that stays disabled until the terms are accepted.
class TermsGatedButton extends StatefulWidget {
  final String termsText;
  final String buttonLabel;
  final VoidCallback onPressed;

  const TermsGatedButton({
    super.key,
    required this.termsText,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  State<TermsGatedButton> createState() => _TermsGatedButtonState();
}

class _TermsGatedButtonState extends State<TermsGatedButton> {
  bool agree = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: agree,
          onChanged: (v) => setState(() => agree = v ?? false),
          title: Text(widget.termsText, style: const TextStyle(fontSize: 13, height: 1.4)),
        ),
        const SizedBox(height: 10),
        AppButton(widget.buttonLabel, onPressed: agree ? widget.onPressed : null),
      ],
    );
  }
}
