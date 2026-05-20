import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'add_activity_screen.dart';
import 'dashboard_screen.dart';
import 'edit_activity_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  List activities = [];

  @override
  void initState() {
    super.initState();
    fetchActivities();
  }

  Future<void> fetchActivities() async {

    final data =
        await ApiService.getActivities();

    setState(() {
      activities = data;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
backgroundColor: Colors.blue,
      appBar: AppBar(
        
        title: const Text("Fitness Tracker",),
        backgroundColor: Colors.pink,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              "Today's Progress",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount: activities.length,

                itemBuilder: (context, index) {

                  final activity =
                      activities[index];

                  return Card(

                    child: ListTile(

                      leading:
                          const Icon(
                        Icons.fitness_center,
                      ),

                      title: Text(
                        activity["exercise_type"],
                      ),

                      subtitle: Text(
                        "${activity["workout_time"]} | "
                        "${activity["calories_burned"]} kcal | "
                        "${activity["steps"]} steps",
                      ),

                      trailing: Row(

                        mainAxisSize:
                            MainAxisSize.min,

                        children: [

                          IconButton(

                            onPressed: () async {

                              await Navigator.push(

                                context,

                                MaterialPageRoute(
                                  builder: (context) =>
                                      EditActivityScreen(
                                    activity: activity,
                                  ),
                                ),

                              );

                              fetchActivities();

                            },

                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),

                          ),

                          IconButton(

                            onPressed: () async {

                              await ApiService
                                  .deleteActivity(
                                activity["id"],
                              );

                              fetchActivities();

                            },

                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),

                          ),

                        ],

                      ),

                    ),

                  );

                },

              ),

            ),

            Center(

              child: ElevatedButton(

                onPressed: () async {

                  await Navigator.push(

                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          const AddActivityScreen(),
                    ),

                  );

                  fetchActivities();

                },

                child: const Text(
                  "Add Activity",
                ),

              ),

            ),

            const SizedBox(height: 10),

            Center(

              child: ElevatedButton(

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          const DashboardScreen(),
                    ),

                  );

                },

                child: const Text(
                  "View Dashboard",
                ),

              ),

            ),

          ],
        ),
      ),
    );
  }
}

