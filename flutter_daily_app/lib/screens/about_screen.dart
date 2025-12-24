import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: const Text(
          "About Application",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // MAIN INFO
            Card(
              color: Colors.white.withOpacity(0.15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Daily Exercise App helps users follow a healthy lifestyle "
                  "by practicing yoga, daily exercises, and achieving fitness goals "
                  "through a simple and attractive interface.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            sectionTitle("Yoga & Meditation"),
            squareIconCard(
              icon: Icons.self_improvement,
              color: Colors.deepPurple,
              text:
                  "Yoga improves flexibility, posture, and mental peace. "
                  "It helps reduce stress and improves concentration.",
            ),

            const SizedBox(height: 16),

            sectionTitle("Daily Exercises"),
            squareIconCard(
              icon: Icons.fitness_center,
              color: Colors.deepPurple,
              text:
                  "Daily exercises like walking, stretching, and cardio "
                  "improve stamina, strength, and overall body fitness.",
            ),

            const SizedBox(height: 16),

            sectionTitle("Fitness Goal"),
            squareIconCard(
              icon: Icons.flag,
              color: Colors.deepPurple,
              text:
                  "Fitness goals motivate users to stay active daily and "
                  "maintain a consistent and healthy exercise routine.",
            ),
          ],
        ),
      ),
    );
  }

  // SECTION TITLE
  static Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  // SQUARE ICON IMAGE CARD (100% RELIABLE)
  static Widget squareIconCard({
    required IconData icon,
    required Color color,
    required String text,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // SQUARE ICON BOX
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 45, color: color),
            ),
            const SizedBox(width: 12),

            // TEXT
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
