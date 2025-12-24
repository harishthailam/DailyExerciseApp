import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Workout Plan",),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          sectionTitle("🌅 Morning Workout"),
          workoutCard("Brisk Walking", "15 mins", Icons.directions_walk),
          workoutCard("Stretching", "10 mins", Icons.self_improvement),

          sectionTitle("☀️ Afternoon Workout"),
          workoutCard("Yoga", "20 mins", Icons.spa),
          workoutCard("Light Cardio", "10 mins", Icons.favorite),

          sectionTitle("🌙 Evening Workout"),
          workoutCard("Strength Training", "25 mins", Icons.fitness_center),
          workoutCard("Relaxation", "10 mins", Icons.bedtime),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple),
      ),
    );
  }

  Widget workoutCard(String title, String time, IconData icon) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.shade100,
          child: Icon(icon, color: Colors.deepPurple),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time),
      ),
    );
  }
}
