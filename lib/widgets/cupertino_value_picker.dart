import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CupertinoValuePicker extends StatefulWidget {
  final double initialValue;
  final double minValue;
  final double maxValue;
  final double step;
  final String Function(double) valueFormatter;
  final ValueChanged<double> onChanged;
  final String label;

  const CupertinoValuePicker({
    super.key,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    required this.step,
    required this.valueFormatter,
    required this.onChanged,
    required this.label,
  });

  @override
  State<CupertinoValuePicker> createState() => _CupertinoValuePickerState();
}

class _CupertinoValuePickerState extends State<CupertinoValuePicker> {
  late double _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showPickerModal(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              widget.valueFormatter(_selectedValue),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }

  void _showPickerModal(BuildContext context) {
    final itemCount = (((widget.maxValue - widget.minValue) / widget.step).round() + 1);
    final initialItem = ((widget.initialValue - widget.minValue) / widget.step).round();

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => Container(
        height: 216,
        padding: const EdgeInsets.only(top: 6),
        margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: CupertinoPicker(
            scrollController: FixedExtentScrollController(initialItem: initialItem),
            itemExtent: 32,
            onSelectedItemChanged: (int index) {
              final newValue = widget.minValue + (index * widget.step);
              setState(() {
                _selectedValue = newValue;
              });
              widget.onChanged(newValue);
            },
            children: List<Widget>.generate(itemCount, (int index) {
              final value = widget.minValue + (index * widget.step);
              return Center(
                child: Text(widget.valueFormatter(value)),
              );
            }),
          ),
        ),
      ),
    );
  }
}
