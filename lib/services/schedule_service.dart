import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class ScheduleService {
  static const String _baseUrl = 'http://192.168.1.7:8000';

  Future<void> saveScheduleAsync({
    required String name,
    required String packageType,
    int? daysCount,
    required List<ScheduleSlotDto> slots,
  }) async {
    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (token == null) {
      throw Exception('User is not authenticated.');
    }

    final payload = {
      'name': name,
      'packageType': packageType,
      'daysCount': daysCount,
      'slots': slots
          .map((slot) => {'dayOfWeek': slot.dayOfWeek, 'time': slot.time})
          .toList(),
    };

    final response = await http.post(
      Uri.parse('$_baseUrl/saveScheduleAsync'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Save schedule failed (${response.statusCode}): ${response.body}',
      );
    }
  }
}

class ScheduleSlotDto {
  ScheduleSlotDto({required this.dayOfWeek, required this.time});

  final int dayOfWeek;
  final String time;
}
