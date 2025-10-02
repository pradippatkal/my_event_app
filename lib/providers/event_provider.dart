import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../services/api_service.dart';

class EventProvider extends ChangeNotifier {
  List<EventModel> _events = [];
  List<EventModel> get events => _events;

  Future<void> loadEvents() async {
    try {
      _events = await ApiService.getEvents();
      notifyListeners();
    } catch (e) {
      print('Error loading events: $e');
    }
  }

  void addEvent(EventModel event) {
    _events.add(event);
    notifyListeners();
  }
  void deleteEvent(String id) {
  _events.removeWhere((event) => event.id == id);
  notifyListeners();
}


}
