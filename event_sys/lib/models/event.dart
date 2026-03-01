
import 'package:event_sys/models/user.dart';

class Event {
  final int id;
  final String title;
  final String description;
  final String startDate;
  final String endDate;
  final String location;
  final String category;
  final int organizerId;
  final List<String> imageUrls; // Change from Uint8List to String (URLs)
  final Set<User> participants;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.location,
    required this.category,
    required this.organizerId,
    required this.imageUrls,
    required this.participants,
  });

  // to json
  Map<String, Object> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'startDate': startDate,
      'endDate': endDate,
      'location': location,
      'category': category,
      'organizerId': organizerId,
      'imageUrls': imageUrls,
    };
  }

  // Convert JSON to Event object
  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      location: json['location'] as String,
      category: json['category'] as String,
      organizerId: json['organizerId'] as int,
      imageUrls: List<String>.from(json['imagePaths'] ?? []), // Convert JSON list to List<String>
      participants: Set<User>.from(json['eventParticipants']?.map((userJson) => User.fromJson(userJson)) ?? []),
    );
  }
}
