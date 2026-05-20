import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static const String baseUrl =
      "http://localhost:2000";

  // GET activities
  static Future<List<dynamic>>
      getActivities() async {

    final response = await http.get(
      Uri.parse("$baseUrl/activities"),
    );

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      return [];

    }

  }

  // POST activity
  static Future<void> addActivity({

    required String exerciseType,
    required String workoutTime,
    required String caloriesBurned,
    required String steps,

  }) async {

    await http.post(

      Uri.parse("$baseUrl/activities"),

      headers: {
        "Content-Type": "application/json"
      },

      body: jsonEncode({

        "exercise_type": exerciseType,
        "workout_time": workoutTime,
        "calories_burned": caloriesBurned,
        "steps": steps,

      }),

    );

  }

  // DELETE activity
  static Future<void> deleteActivity(
      int id) async {

    await http.delete(

      Uri.parse(
        "$baseUrl/activities/$id",
      ),

    );

  }
  static Future<void> updateActivity({

  required int id,
  required String exerciseType,
  required String workoutTime,
  required String caloriesBurned,
  required String steps,

}) async {

  await http.put(

    Uri.parse(
      "$baseUrl/activities/$id",
    ),

    headers: {
      "Content-Type": "application/json",
    },

    body: jsonEncode({

      "exercise_type": exerciseType,
      "workout_time": workoutTime,
      "calories_burned": caloriesBurned,
      "steps": steps,

    }),

  );

}

}