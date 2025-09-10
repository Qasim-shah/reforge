
import 'package:flutter/material.dart';

class MealTrackerScreen extends StatelessWidget {
  const MealTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Tracker'),
      ),
      body: const Center(
        child: Text('Meal Tracker Screen'),
        // TODO: Implement meal tracking UI
      ),
    );
  }
}
