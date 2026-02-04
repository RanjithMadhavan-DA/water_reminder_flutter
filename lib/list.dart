import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/flutter_event.dart';
import '../bloc/flutter_bloc.dart';
import '../bloc/flutter_state.dart';

class ReminderListScreen extends StatelessWidget {
  const ReminderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reminders List")),
      body: BlocBuilder<ReminderBloc, ReminderState>(
        builder: (context, state) {
          if (state is ReminderLoaded) {
            if (state.reminders.isEmpty) {
              return const Center(child: Text("No reminders added"));
            }

            return ListView.builder(
              itemCount: state.reminders.length,
              itemBuilder: (context, index) {
                final reminder = state.reminders[index];

                return ListTile(
                  leading: Icon(
                    reminder.isAuto! ? Icons.autorenew : Icons.calendar_today,
                  ),
                  title: Text(
                    reminder.isAuto! ? "Auto Reminder" : "Custom Reminder",
                  ),
                  subtitle: Text(reminder.time.toString()),

                  // Delete only custom reminders
                  trailing: reminder.isAuto!
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context.read<ReminderBloc>().add(
                              DeleteCustomEvent(reminder.id!),
                            );
                          },
                        ),
                );
              },
            );
          }

          return const Center(child: Text("No reminders"));
        },
      ),
    );
  }
}
