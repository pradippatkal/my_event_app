class EventModel {
  final String id;
  final String title;
  final String date;
  final String location;
  final String description;
  final double price;
  final double latitude;
  final double longitude;
  final String imagePath;
  final int capacity;
  

  EventModel({
    required this.title,
    required this.date,
    required this.location,
    required this.description,
    required this.price,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
    required this.capacity,
    required this.id,
  });
}
