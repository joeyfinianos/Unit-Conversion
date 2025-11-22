import 'package:flutter/material.dart';
import 'conversion_page.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> conversionTypes = [
    {"name": "Length", "icon": Icons.straighten, "color": Colors.orange},
    {"name": "Weight", "icon": Icons.fitness_center, "color": Colors.green},
    {"name": "Temperature", "icon": Icons.thermostat, "color": Colors.red},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Unit Converter"),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: conversionTypes.map((type) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConversionPage(conversionType: type["name"]),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: type["color"],
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(vertical: 25),
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(type["icon"], size: 28, color: Colors.white),
                      SizedBox(width: 15),
                      Text(
                        type["name"],
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
