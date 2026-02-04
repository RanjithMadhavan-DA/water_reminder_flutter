import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/flutter_bloc.dart';

import '../bloc/flutter_event.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Date & Time")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Pick Date & Time"),
          onPressed: () async {
            final DateTime? date = await showDatePicker(
              context: context,
              firstDate: DateTime.now(),
              lastDate: DateTime(2100),
              initialDate: DateTime.now(),
              builder: (context, child) {
                return Theme(data: Theme.of(context), child: child!);
              },
            );

            if (date == null) return;

            final TimeOfDay? time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
              builder: (context, child) {
                return Theme(data: Theme.of(context), child: child!);
              },
            );

            if (time == null) return;

            final selectedDateTime = DateTime(
              date.year,
              date.month,
              date.day,
              time.hour,
              time.minute,
            );

            context.read<ReminderBloc>().add(AddCustomEvent(selectedDateTime));

            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
