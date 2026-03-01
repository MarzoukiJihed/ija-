import 'dart:convert';

import 'package:event_sys/models/ticket.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class TicketService {

  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/tickets';

    Future<List<Ticket>> getTicketsByEventId(String token, int eventId) async {
    try {
      var url = Uri.parse("$baseUrl/$eventId");

      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });


      if (response.statusCode == 200) {
        List<dynamic> ticketsData = json.decode(response.body);
        return ticketsData.map((ticket) {
          return Ticket.fromJson(ticket);
        }).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // Future <Map<String,double>>getTicketPriceMinMax(String token) async {
  //   try{
  //     var url =Uri.parse("$baseUrl/min-max-price");
  //     var response = await http.get(url, headers: {
  //       'Authorization': 'Bearer $token',
  //       'Content-Type': 'application/json',
  //     });
  //     if(response.statusCode == 200){
  //       var data = json.decode(response.body);
  //       return data;
  //     }else{
  //       return {};
  //     }
  //   }catch(e){
  //     return {};
  //   }
    Future <double> getMimPrice(String token) async {
    try{
      var url =Uri.parse("$baseUrl/min-price");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
      if(response.statusCode == 200){
        var data = json.decode(response.body);
        return data;
      }else{
        return 0.0;
      }
    }catch(e){
      return 0.0;
    }
  }
  Future <double> getMaxPrice(String token) async {
    try{
      var url =Uri.parse("$baseUrl/max-price");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });
      if(response.statusCode == 200){
        var data = json.decode(response.body);
        return data;
      }else{
        return 0.0;
      }
    }catch(e){
      return 0.0;
    }
  }

  
}