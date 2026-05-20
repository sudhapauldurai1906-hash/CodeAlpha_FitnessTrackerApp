import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() =>
      _AddActivityScreenState();
}

class _AddActivityScreenState
    extends State<AddActivityScreen> {

  final TextEditingController exerciseController =
      TextEditingController();

  final TextEditingController workoutController =
      TextEditingController();

  final TextEditingController caloriesController =
      TextEditingController();

  final TextEditingController stepsController =
      TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 146, 210, 247),

      appBar: AppBar(
        title: const Text("Add Activity"),
        backgroundColor: const Color.fromARGB(255, 214, 137, 185),
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(

            children: [

              TextField(
                controller: exerciseController,
                decoration: const InputDecoration(
                  labelText: "Exercise Type",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: workoutController,
                decoration: const InputDecoration(
                  labelText: "Workout Time",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: caloriesController,
                decoration: const InputDecoration(
                  labelText: "Calories Burned",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 15),

              TextField(
                controller: stepsController,
                decoration: const InputDecoration(
                  labelText: "Steps",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 30),

              ElevatedButton(

                onPressed: () async {

                  setState(() {
                    isLoading = true;
                  });

                  try {

                    await ApiService.addActivity(

                      exerciseType:
                          exerciseController.text,

                      workoutTime:
                          workoutController.text,

                      caloriesBurned:
                          caloriesController.text,

                      steps:
                          stepsController.text,

                    );

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content:
                            Text("Activity Added"),
                      ),
                    );

                    Navigator.pop(context);

                  } catch (e) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          "Error: $e",
                        ),
                      ),
                    );

                  }

                  setState(() {
                    isLoading = false;
                  });

                },

                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Save Activity"),
              )

            ],
          ),
        ),
      ),
    );
  }
}