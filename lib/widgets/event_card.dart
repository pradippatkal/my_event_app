import 'package:flutter/material.dart';

import '../models/event_model.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const EventCard({
    super.key,
    required this.event,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        title: Text(event.title, style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${event.date}  •  ${event.location}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.delete, color: Colors.deepPurple),
              onPressed: onDelete,
              tooltip: 'Delete',
            ),
            IconButton(
              icon: Icon(Icons.edit, color: Colors.deepPurple),
              onPressed: onEdit,
              tooltip: 'Edit',
            ),

            Icon(Icons.arrow_forward_ios_rounded, size: 20),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
