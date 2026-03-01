import 'dart:developer';
import 'dart:typed_data';

import 'package:event_sys/services/event_service.dart';
import 'package:event_sys/utils/constants/maps.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../models/event.dart';

class EventController extends GetxController {
  
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  final EventService eventService = EventService();
  
  final RxString input = ''.obs;
  final RxString endDateError = ''.obs;
  final RxString startDateError = ''.obs;

  final tunisia = Maps.tunisia;
  List<String> selectedDelegations = [];
  RxList<Event> filteredEvents = <Event>[].obs;
  RxList<String> selectedCategories = <String>[].obs;
  final Rx<RangeValues> selectedPriceRange = RangeValues(0, 1000).obs;
 
   

  // Event properties
  RxList<Uint8List> images = <Uint8List>[].obs;
  List<String> imageNames = [];
  RxString startDate = ''.obs;
  RxString endDate = ''.obs;
  RxString description = ''.obs;
  RxString type = ''.obs;
  RxString name = ''.obs;
  RxString location = ''.obs;
  // end Event properties


  

  /// Ticket properties
  var ticketType = ''.obs;
  var ticketQuantity = 0.obs;
  var ticketPrice = 0.0.obs;
  RxList<Map<String, dynamic>> tickets = RxList<Map<String, dynamic>>([]);

  var selectedGovernorate = "".obs;
  var selectedDelegation = "".obs;
  var selectedArea = "".obs;
  var address = "".obs;

  RxBool isLoading = false.obs;

   // Observable loading state
  var event = Rxn<Event>(); // Reactive nullable object
  var events = [].obs; // Reactive list of events
  var eventsByCategory = [].obs; // Reactive list of events
  var myEvents = [].obs; // Reactive list of events
  RxList<String> categories = <String>[].obs;
  final ImagePicker _picker = ImagePicker();

  List<String> get governorates {
    return tunisia.keys.toList();
  }

  // Récupérer la liste des régions selon la ville sélectionnée
  List<String> get delegations {
    if (selectedGovernorate.value.isNotEmpty) {
      return tunisia[selectedGovernorate.value]?.keys.toList() ?? [];
    }
    return [];
  }

  // Récupérer la liste des localités selon la région sélectionnée
  List<String> get areas {
    if (selectedGovernorate.value.isNotEmpty && selectedDelegation.value.isNotEmpty) {
      return tunisia[selectedGovernorate.value]?[selectedDelegation.value] ?? [];
    }
    return [];
  }

  void setGovernorate(String governorate) {
    selectedGovernorate.value = governorate;
    selectedDelegation.value = ""; // Reset région
    selectedArea.value = ""; // Reset localité
  }

  void setDelegation(String delegation) {
    selectedDelegation.value = delegation;
    selectedArea.value = ""; // Reset localité
  }

  void setArea(String area) {
    selectedArea.value = area;
  }

  void setAddress(String address) {
    this.address.value = address;
  }

  void setLocation() {
    if (selectedGovernorate.value.isNotEmpty && selectedDelegation.value.isNotEmpty && selectedArea.value.isNotEmpty) {
      location.value = "${selectedGovernorate.value}, ${selectedDelegation.value}, ${selectedArea.value}, ${address.value}";
    } else if (selectedGovernorate.value.isNotEmpty && selectedDelegation.value.isNotEmpty) {
      location.value = "${selectedGovernorate.value}, ${selectedDelegation.value}, ${address.value}";
    } else if (selectedGovernorate.value.isNotEmpty) {
      location.value = "${selectedGovernorate.value}, ${address.value}";
    } else {
      location.value = address.value;
    }
  }

  void clearLocation() {
    selectedGovernorate.value = "";
    selectedDelegation.value = "";
    selectedArea.value = "";
    address.value = "";
    location.value = "";
  }

  Future<void> pickImages() async {
    final List<XFile> pickedFiles = await _picker.pickMultiImage();

    if (pickedFiles.isNotEmpty) {
      for (var file in pickedFiles) {
        Uint8List imageBytes = await file.readAsBytes();
        String imageName = file.name;
        images.add(imageBytes);
        imageNames.add(imageName);
      }
    } else {
      return;
    }
  }

  // checks if all fields are filled
  bool checkFields() {
    return images.isNotEmpty &&
        startDate.value.isNotEmpty &&
        endDate.value.isNotEmpty &&
        description.value.isNotEmpty &&
        type.value.isNotEmpty &&
        name.value.isNotEmpty;
  }

  Future<bool> createEvent() async {
    if (!checkFields()) {
      Get.snackbar(
        "Error",
        "Please fill all fields and add at least one image.",
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
        backgroundColor: Colors.red,
        icon: const Icon(Icons.error, color: Colors.white),
      );
      return false;
    }

    isLoading.value = true; // Show loading state

    String token = await storage.read(key: 'jwt_token') ?? '';
    var response = await eventService.addEvent(
      token: token, // Pass JWT token
      title: name.value,
      description: description.value,
      startDate: startDate.value,
      endDate: endDate.value,
      location: location.value, // Modify as needed
      category: type.value,
      images: images, 
      imageNames: imageNames,
      tickets: tickets
    );

    isLoading.value = false; // Hide loading state
    return response;
  }

  Future<void> loadEvents() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    isLoading.value = true;
    log(token);
    var fetchedEvents = await eventService.getEvents(token);

    if (fetchedEvents.isNotEmpty) {
      events.value = fetchedEvents;
    }
    
    isLoading.value = false;
  }

  Future<void> getMyEvents() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    isLoading.value = true;
    var fetchedEvents = await eventService.getMyEvents(token);

    if (fetchedEvents.isNotEmpty) {
      myEvents.value = fetchedEvents;
    } else {
      myEvents.value = [];
      return;
    }
    isLoading.value = false;
  }

  Future<void> getCategories() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    isLoading.value = true;
    var fetchedCategories = await eventService.getEventCategories(token);
    if (fetchedCategories.isNotEmpty) {
      categories.value = fetchedCategories;
    } else {
      categories.value = [];
      return;
    }
    isLoading.value = false;
  }

  Future<void> getEventByCategory(String category) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    isLoading.value = true;
    var fetchedEventsByCategory = await eventService.getEventsByCategory(category, token);
    if (fetchedEventsByCategory.isNotEmpty) {
      eventsByCategory.value = fetchedEventsByCategory;
      update();
    } else {
      return;
    }
    isLoading.value = false;
  }

  Future<void> getEventById(int eventId) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      isLoading.value = true;
      event.value = (await eventService.getEventById(eventId, token)); // Example service call
      isLoading.value = false;
      log("Event fetched: ${event.value?.title}");
    } catch (e) {
      log("Error fetching event: $e");
    }
  }

  Future<void> deleteEvent(int eventId) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      isLoading.value = true;
      await eventService.deleteEvent(token, eventId);
      events.removeWhere((event) => event.id == eventId);
      myEvents.removeWhere((event) => event.id == eventId);
      isLoading.value = false;
      log("Event deleted");
    } catch (e) {
      log("Error deleting event: $e");
    }
  }

  // update event's details
  Future<void> updateEvent(int eventId) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      isLoading.value = true;
      await eventService.updateEvent(eventId, token, name.value, startDate.value, endDate.value);
      isLoading.value = false;
      log("Event updated");
    } catch (e) {
      log("Error updating event: $e");
    }
  }

  /// filterEvents
  Future<void> filterEvents({String title = ""}) async {
    isLoading.value = true;

    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      var fetchedEvents = await eventService.searchEvents(title, token, selectedCategories, location.value);
      if (fetchedEvents.isNotEmpty) {
        filteredEvents.value = fetchedEvents;
        update();
      } else {
        fetchedEvents = [];
        isLoading.value = false;
        return;
      }
    } catch (e) {
      log("Error fetching events by category: $e");
    }
    isLoading.value = false;
  }
  
  @override
  void onInit() {
    getCategories();
    loadEvents();
    super.onInit();
  }

  void resetFilters() {
    selectedCategories.clear();
    location.value = "";
    filterEvents();
  }

}