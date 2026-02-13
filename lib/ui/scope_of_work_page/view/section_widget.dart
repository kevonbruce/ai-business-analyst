import 'package:ai_business_analyst/ui/components/app_textfield_widget.dart';
import 'package:flutter/material.dart';

class SectionWidget extends StatefulWidget {
  const SectionWidget({
    required this.id,
    required this.initialName,
    required this.initialDesc,
    required this.onNameChanged,
    required this.onDescChanged,
    required this.onTapCross,
    super.key,
  });

  final int id;
  final String initialName;
  final String initialDesc;
  final ValueChanged<String?> onNameChanged;
  final ValueChanged<String?> onDescChanged;
  final void Function() onTapCross;

  @override
  State<SectionWidget> createState() => _SectionWidgetState();
}

class _SectionWidgetState extends State<SectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                const Spacer(),
                CircularButtonWithIcon(
                  onTap: widget.onTapCross,
                ),
              ],
            ),
            AppTextfieldWidget(
              title: 'Section Name',
              initialText: widget.initialName,
              onChanged: (text) {
                widget.onNameChanged(text);
              },
            ),
            AppTextfieldWidget(
              title: 'Section Desc',
              initialText: widget.initialDesc,
              maxLines: 3,
              onChanged: (text) {
                widget.onDescChanged(text);
              },
            )
          ],
        ),
      ),
    );
  }
}

class CircularButtonWithIcon extends StatefulWidget {
  const CircularButtonWithIcon({
    required this.onTap,
    super.key,
  });

  final void Function()? onTap;

  @override
  State<CircularButtonWithIcon> createState() => _CircularButtonWithIconState();
}

class _CircularButtonWithIconState extends State<CircularButtonWithIcon> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 24.0,
        height: 24.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.primary,
        ),
        child: const Center(
          child: Icon(
            Icons.close,
            color: Colors.white,
            size: 16.0, // Adjust the size of the icon
          ),
        ),
      ),
    );
  }
}
