import 'package:flutter/material.dart';

class RestaurantDetailsScreen extends StatelessWidget {
  final String name;
  final String image;
  final double rating;
  final String type;
  final String time;

  const RestaurantDetailsScreen({
    super.key,
    required this.name,
    required this.image,
    required this.rating,
    required this.type,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text("⭐ $rating • $type"),
                const SizedBox(height: 5),
                Text("⏱ $time"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
