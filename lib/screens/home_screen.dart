import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_event_app/widgets/app_bar.dart';
import 'package:provider/provider.dart';

import '../models/event_model.dart';
import '../providers/event_provider.dart';
import '../widgets/custom_alert_dialog.dart';
import '../widgets/custom_button.dart';
import '../widgets/event_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<void> _loadEventsFuture;

  @override
  void initState() {
    super.initState();
    _loadEventsFuture = Provider.of<EventProvider>(context, listen: false).loadEvents();
  }

  void _confirmDelete(BuildContext context, String eventId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'Delete Event',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        content: const Text('Are you sure you want to delete this event?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Provider.of<EventProvider>(context, listen: false).deleteEvent(eventId);
              Navigator.of(ctx).pop();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _editEvent(EventModel event) {
    showDialog(
      context: context,
      builder: (ctx) => const CustomAlertDialog(message: 'Edit functionality coming soon!'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = Provider.of<EventProvider>(context);

    return Scaffold(
      // backgroundColor: Colors.grey[50],
      appBar: CustomAppBar(label: 'TapNGo'),

      body: SafeArea(
        child: FutureBuilder(
          future: _loadEventsFuture,
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Colors.deepPurple[50],
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Welcome Back, Pradip 👋',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Check out upcoming events below.',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: eventProvider.events.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Lottie.asset('assets/no_events.json', height: 180),
                              const SizedBox(height: 20),
                              const Text(
                                'No Events Found',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Tap below to create your first event.',
                                style: TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          itemCount: eventProvider.events.length,
                          itemBuilder: (ctx, index) {
                            return EventCard(
                              event: eventProvider.events[index],
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/eventDetail',
                                arguments: eventProvider.events[index],
                              ),
                              onEdit: () => _editEvent(eventProvider.events[index]),
                              onDelete: () =>
                                  _confirmDelete(context, eventProvider.events[index].id),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomButton(
                    label: 'Create New Event',
                    onPressed: () => Navigator.pushNamed(context, '/createEvent'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
