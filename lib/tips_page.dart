import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Healthy Tips")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            "Daily Health Tips",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text("• Drink water regularly"),
          SizedBox(height: 8),
          Text("• Take a short walk every hour"),
          SizedBox(height: 8),
          Text("• Practice deep breathing"),
          SizedBox(height: 8),
          Text("• Sleep 7–8 hours nightly"),
          SizedBox(height: 8),
          Text("• Reduce sugary drinks"),
          SizedBox(height: 8),
          Text("• Eat more fresh fruits and vegetables"),
        ],
      ),
    );
  }
}
