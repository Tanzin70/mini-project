import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});
  Widget notification(IconData icon, String title, String time) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration:BoxDecoration(
              color: Color.fromRGBO(255, 179, 0, 1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style:TextStyle(fontSize: 17)),
              Text(time, style:TextStyle(color: Colors.grey, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications",style:TextStyle(fontSize: 30)),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("Today", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          notification(Icons.shopping_bag, "Your grocery list is empty", "5h ago"),
          const SizedBox(height: 25),
          const Text("This Week", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          notification(Icons.shopping_bag, "Carrots added to your list", "1 day ago"),
          notification(Icons.receipt_long, "Your monthly usage is ready", "3 days ago"),
          const SizedBox(height: 25),
          const Text("Earlier", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          notification(Icons.store, "Stock reminder: Veggies running low", "1 week ago"),
        ],
      ),
    );
  }
}

