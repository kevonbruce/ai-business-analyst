import 'package:ai_business_analyst/utils/string_utils.dart';
import 'package:flutter/material.dart';

class AppTextfieldWidget extends StatefulWidget {
  const AppTextfieldWidget({
    super.key,
    required this.title,
    required this.initialText,
    required this.onChanged,
    this.maxLines = 1,
    this.placeholder,
  });

  final String title;
  final String initialText;
  final String? placeholder;
  final int maxLines;
  final ValueChanged<String?> onChanged;

  @override
  State<AppTextfieldWidget> createState() => _AppTextfieldWidgetState();
}

class _AppTextfieldWidgetState extends State<AppTextfieldWidget> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.initialText;
  }

  String? get _errorText {
    final text = _controller.value.text;
    if (text.isEmpty) {
      return 'Can\'t be empty';
    }
    if (text.length < 4) {
      return 'Too short';
    }
    return null;
  }

  bool get isFieldValidated {
    return (_errorText == null || _controller.value.text.isEmpty);
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, TextEditingValue value, __) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w900,
                    ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(
                    color: isFieldValidated
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.error,
                    width: 2.0,
                  ),
                  color: Colors.white,
                ),
                child: TextField(
                  controller: _controller,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: widget.maxLines,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  decoration: InputDecoration(
                    hintText: 'Enter Text',
                    hintStyle: Theme.of(context).textTheme.bodyMedium,
                    contentPadding: const EdgeInsets.all(10.0),
                    border: InputBorder.none,
                  ),
                  onChanged: (text) {
                    widget.onChanged((_errorText == null) ? text : null);
                  },
                ),
              ),
              Visibility(
                visible: !isFieldValidated,
                child: Text(
                  _errorText ?? emptyString,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}


/*
TextFormField(
              controller: _controller,
              validator: (value) {
                return (value != null && value.contains('@'))
                    ? 'Do not use the @ char.'
                    : null;
              },
              decoration: InputDecoration(
                hintText: 'Enter Text',
                label: const Text('Title'),
                contentPadding: const EdgeInsets.all(10.0),
                border: InputBorder.none,
                error: _errorText != null ? Text(_errorText!) : null,
                errorStyle: const TextStyle(color: Colors.red),
                fillColor: Colors.amber,
              ),
              onChanged: (text) {
                widget.onChanged((_errorText == null) ? text : null);
              },
            )
*/