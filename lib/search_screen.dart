import 'package:flutter/material.dart';
import 'travel_form_screen.dart';

class SearchScreen extends StatelessWidget {
  final List<Map<String, dynamic>> locations = [
    {
      "name": "Legoland Malaysia",
      "image": "assets/Legoland_Logo.png" // Replace with actual logo
    },
    {
      "name": "Kota Tinggi Firefly Park",
      "image": "assets/Firefly_Logo.jpeg" // Replace with actual logo
    },
    {
      "name": "Arulmigu Sri Rajakaliamman",
      "image": "assets/Temple_Logo.png" // Replace with actual logo
    },
    {
      "name": "Johor Zoo",
      "image": "assets/Zoo_Logo.png" // Replace with actual logo
    },
    {
      "name": "Istana Besar / Royal Abu Bakar Museum",
      "image": "assets/Museum_Logo.jpeg" // Replace with actual logo
    },
    {
      "name": "Desaru Beach / Adventure Waterpark",
      "image": "assets/Beach_Logo.jpeg" // Replace with actual logo
    },
    {
      "name": "Taman Rekreasi Hutan Bandar",
      "image": "assets/Hutan_Logo.jpeg" // Replace with actual logo
    },
    {
      "name": "Rumah Limas",
      "image": "assets/Rumah_Logo.jpeg" // Replace with actual logo
    },
  ];

  SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/background.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Foreground content
          SafeArea(
            child: Column(
              children: [
                // App Bar
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  color: Color(0xFF0097A7).withOpacity(0.95),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Choose Destination",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // Locations Grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.8,
                      ),
                      itemCount: locations.length,
                      itemBuilder: (context, index) {
                        final location = locations[index];
                        return _buildDestinationCard(context, location, index);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationCard(BuildContext context, Map<String, dynamic> location, int index) {
    final List<Color> cardColors = [
      Color(0xFF0097A7), // Teal
      Color(0xFFFF5722), // Deep Orange
      Color(0xFF2E7D32), // Emerald Green
      Color(0xFF9C27B0), // Purple
      Color(0xFFF44336), // Red
      Color(0xFFFF9800), // Amber
      Color(0xFF2196F3), // Blue
      Color(0xFF795548), // Brown
    ];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TravelFormScreen(location: location["name"]),
            ),
          );

          if (result != null) {
            Navigator.pop(context, result);
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: cardColors[index % cardColors.length],
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Destination Logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    location["image"],
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback icon if image doesn't exist
                      return Icon(
                        Icons.place,
                        color: cardColors[index % cardColors.length],
                        size: 30,
                      );
                    },
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Location Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  location["name"],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              SizedBox(height: 8),

              // Arrow indicator
              Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}