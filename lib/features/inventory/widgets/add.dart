import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomInput extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final bool readOnly;

  const CustomInput({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.inputFormatters,
    this.onTap,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          inputFormatters: inputFormatters,
          readOnly: readOnly,
          onTap: onTap,
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: readOnly
                ? const Icon(Icons.calendar_today_outlined)
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
        ),
      ],
    );
  }
}

class AutocompleteInput extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final Future<List<String>> Function(String) fetchSuggestions;
  final String? Function(String?)? validator;

  const AutocompleteInput({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.fetchSuggestions,
    this.validator,
  });

  @override
  State<AutocompleteInput> createState() => _AutocompleteInputState();
}

class _AutocompleteInputState extends State<AutocompleteInput> {
  List<String> _options = [];

  Future<void> _loadSuggestions(String query) async {
    if (query.isEmpty) {
      setState(() => _options = []);
      return;
    }

    final result = await widget.fetchSuggestions(query);
    setState(() => _options = result);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),

        Autocomplete<String>(
          optionsBuilder: (TextEditingValue value) {
            return _options.where(
              (o) => o.toLowerCase().contains(value.text.toLowerCase()),
            );
          },
          onSelected: (selection) {
            widget.controller.text = selection;
          },
          fieldViewBuilder: (
            context,
            textController,
            focusNode,
            onFieldSubmitted,
          ) {
            textController.text = widget.controller.text;

            return TextFormField(
              controller: textController,
              focusNode: focusNode,
              validator: widget.validator,
              onChanged: _loadSuggestions, // 👈 AQUÍ
              decoration: InputDecoration(
                hintText: widget.hint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}


