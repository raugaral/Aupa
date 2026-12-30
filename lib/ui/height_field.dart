import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// A desk height in centimetres. Only reports heights a desk can have.
class HeightField extends StatefulWidget {
  const HeightField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  static const min = 55;
  static const max = 135;

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  State<HeightField> createState() => _HeightFieldState();
}

class _HeightFieldState extends State<HeightField> {
  late final _text = TextEditingController(text: '${widget.value}');
  bool _valid = true;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _changed(String text) {
    final cm = int.tryParse(text);
    final valid = cm != null && cm >= HeightField.min && cm <= HeightField.max;
    if (valid != _valid) setState(() => _valid = valid);
    if (valid) widget.onChanged(cm);
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _text,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(3),
    ],
    decoration: InputDecoration(
      labelText: widget.label,
      errorText: _valid ? null : L10n.of(context).heightRange,
    ),
    onChanged: _changed,
  );
}
