import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditActivityScreen extends StatefulWidget {

  final dynamic activity;

  const EditActivityScreen({
    super.key,
    required this.activity,
  });

  @override
  State<EditActivityScreen> createState() =>
      _EditActivityScreenState();
}

class _EditActivityScreenState
    extends State<EditActivityScreen> {

  late TextEditingController
      exerciseController;

  late TextEditingController
      workoutController;

  late TextEditingController
      caloriesController;

  late TextEditingController
      stepsController;

  @override
  void initState() {

    super.initState();

    exerciseController =
        TextEditingController(
      text:
      widget.activity["exercise_type"],
    );

    workoutController =
        TextEditingController(
      text:
      widget.activity["workout_time"],
    );

    caloriesController =
        TextEditingController(
      text:
      widget.activity["calories_burned"]
          .toString(),
    );

    stepsController =
        TextEditingController(
      text:
      widget.activity["steps"]
          .toString(),
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.yellow,

      appBar: AppBar(

        title: const Text("Edit Activity"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller:
                  exerciseController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Exercise Type",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  workoutController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Workout Time",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  caloriesController,
              decoration:
                  const InputDecoration(
                labelText:
                    "Calories Burned",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  stepsController,
              decoration:
                  const InputDecoration(
                labelText: "Steps",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: () async {

                await ApiService
                    .updateActivity(

                  id:
                  widget.activity["id"],

                  exerciseType:
                      exerciseController.text,

                  workoutTime:
                      workoutController.text,

                  caloriesBurned:
                      caloriesController.text,

                  steps:
                      stepsController.text,

                );

                Navigator.pop(context);

              },

              child:
                  const Text("Update"),
            ),

          ],
        ),
      ),
    );
  }
}