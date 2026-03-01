import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../utils/constants/api_constants.dart';
import '../models/event.dart'; // Make sure to import the Event model

class EventService {
  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/events';

  // Method to add an event (unchanged)
  Future<bool> addEvent({
    required String token,
    required String title,
    required String description,
    required String startDate,
    required String endDate,
    required String location,
    required String category,
    required List<Uint8List> images,
    required List<String> imageNames,
    required List<Map<String, dynamic>> tickets
  }) async {
    try {
      var url = Uri.parse("$baseUrl/create");

      var request = http.MultipartRequest("POST", url);
      request.headers["Authorization"] = "Bearer $token"; // JWT Authentication

      // Add text fields
      request.fields["title"] = title;
      request.fields["description"] = description;
      request.fields["startDate"] = startDate;
      request.fields["endDate"] = endDate;
      request.fields["location"] = location;
      request.fields["category"] = category;

      // Attach images
      for (var i = 0; i < images.length; i++) {
        request.files.add(http.MultipartFile.fromBytes(
          "image", // Must match backend param name
          images[i],
          filename: imageNames[i],
        ));
      }

      request.fields["tickets"] = jsonEncode(tickets); // Convert tickets to JSON string
      log(request.fields.toString());
      // Send request
      var response = await request.send();

      return response.statusCode == 201;
    } catch (e) {
      log("Exception: ${e.toString()}");
      return false;
    }
  }

  // Method to fetch all events with their images and return Event model list
  Future<List<Event>> getEvents(String token) async {
    try {
      var url = Uri.parse("$baseUrl/all");

      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
      if (response.statusCode == 200) {
        List<dynamic> eventsData = json.decode(response.body);
        return eventsData.map((event) {
          return Event.fromJson(event);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<List<Event>> getMyEvents(String token) async {
    try {
      var url = Uri.parse("$baseUrl/getMyEvents");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        List<dynamic> eventsData = json.decode(response.body);
        return eventsData.map((event) {
          return Event.fromJson(event);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<bool> deleteEvent(String token, int eventId) async {
    try {
      var url = Uri.parse("$baseUrl/delete/$eventId");
      var response = await http.delete(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
    return response.statusCode == 200;
    } catch (e) {
      return false;
      
    }
  }

  Future<List<String>> getEventCategories(String token) async {
    try {
      var url = Uri.parse("$baseUrl/getCategories");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        List<dynamic> categoriesData = json.decode(response.body);
        return categoriesData.map((category) => category.toString()).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future <List<Event>> getEventsByCategory(String category, String token) async {
    try {
      var url = Uri.parse("$baseUrl/category/$category");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
      if (response.statusCode == 200) {
        List<dynamic> eventsData = json.decode(response.body);
        return eventsData.map((event) {
          return Event.fromJson(event);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  Future<Event?> getEventById(int id, String token) async {
    try {
      var url = Uri.parse("$baseUrl/$id");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        var eventData = json.decode(response.body);
        return Event.fromJson(eventData);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateEvent(int eventId, String token, String title, String startDate, String endDate) async {
    try {
     final response = await http.patch(
        Uri.parse('$baseUrl/update/$eventId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'title': title,
          'startDate': startDate,
          'endDate': endDate,
        }),
      );
     
      return response.statusCode == 200;
    } catch (e) {
      log("Exception: ${e.toString()}");
      return false;
    }
  }

  Future <List<Event>> searchEvents(
    String title, 
    String token, 
    List<String> categories, 
    String location
  ) async {
    await Future.delayed(Duration(seconds: 1));
    try {
      var url = Uri.parse("$baseUrl/search?title=$title&categories=${categories.join(',')}&location=$location");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
      if (response.statusCode == 200) {
        List<dynamic> eventsData = json.decode(response.body);
        return eventsData.map((event) {
          return Event.fromJson(event);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
  
} 