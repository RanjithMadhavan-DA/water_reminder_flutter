import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:water_reminder/bloc/flutter_event.dart';
import 'bloc/flutter_bloc.dart';
import 'bloc/flutter_state.dart';
import 'bloc/flutter_event.dart';
import 'model/remider_model.dart';
import 'calender.dart';
import 'list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Water Drinking Reminder")),
      body: BlocBuilder<ReminderBloc, ReminderState>(
        builder: (context, state) {
          if (state is ReminderInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ReminderLoaded) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Hydration Icon
                  const Icon(Icons.water_drop, size: 100, color: Colors.blue),

                  const SizedBox(height: 10),

                  // Auto reminder status
                  Text(
                    state.autoEnabled
                        ? "Auto Reminder: ON (Every 2 hours)"
                        : "Auto Reminder: OFF",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 10),

                  // Enable / Disable auto
                  ElevatedButton(
                    onPressed: () {
                      context.read<ReminderBloc>().add(
                        state.autoEnabled
                            ? DisableAutoEvent()
                            : EnableAutoEvent(),
                      );
                    },
                    child: Text(
                      state.autoEnabled
                          ? "Disable Auto Reminder"
                          : "Enable Auto Reminder",
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Navigate to Calendar
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider.value(
                            value: context.read<ReminderBloc>(),
                            child: const CalendarScreen(),
                          ),
                        ),
                      );
                    },
                    child: const Text("Add Custom Reminder"),
                  ),
                  SizedBox(height: 30),
                  // // Navigate to Reminder List
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ReminderListScreen(),
                        ),
                      );
                    },
                    child: const Text("View Reminders"),
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}
