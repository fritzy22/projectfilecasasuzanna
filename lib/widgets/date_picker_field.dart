import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatelessWidget {
  final String label;
  final DateTime? value;
  final VoidCallback? onTap;
  final String dateFormat;
  final String placeholder;

  const DatePickerField({
    super.key,
    required this.label,
    required this.value,
    this.onTap,
    this.dateFormat = 'yyyy-MM-dd',
    this.placeholder = "Select Date",
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: Text(
          value == null ? placeholder : DateFormat(dateFormat).format(value!),
        ),
      ),
    );
  }
}

Future<DateTime?> pickDateFromContext(BuildContext context) async {
  return showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime(2030),
  );
}
