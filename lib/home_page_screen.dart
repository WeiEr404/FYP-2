import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'result_screen.dart';
import 'profile_screen.dart'; // Keep this import

class HomePage extends StatefulWidget {
  final String userName;

  const HomePage({Key? key, required this.userName}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Empty plans list
  List<Map<String, dynamic>> plans = [];

  void _markAsDone(int index) {
    setState(() {
      plans[index]["done"] = true;
    });
  }

  void _deletePlan(int index) {
    setState(() {
      plans.removeAt(index);
    });
  }

  void _viewPlan(int index) {
    final plan = plans[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          plan: plan["plan"],
          location: plan["title"],
          isViewOnly: true,
        ),
      ),
    );
  }

  void _navigateToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen()),
    );
  }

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
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TOP BAR - UPDATED WITH PROFILE IMAGE CLICK
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // Profile Image - Now clickable
                          GestureDetector(
                            onTap: _navigateToProfile,
                            child: CircleAvatar(
                              radius: 24,
                              backgroundImage: AssetImage('assets/ProfilePic.jpg'),
                            ),
                          ),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Hello,", style: TextStyle(fontSize: 20, color: Colors.black)),
                              Text(
                                widget.userName,
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blueAccent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Removed the separate profile button
                      IconButton(
                        icon: Icon(Icons.notifications_none, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),

                  SizedBox(height: 24),

                  // "Plan a Trip" button
                  Center(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.travel_explore),
                      label: Text("Plan a Trip"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SearchScreen()),
                        );

                        // Add the new plan to the list
                        if (result != null && result is Map<String, dynamic>) {
                          setState(() {
                            plans.add(result);
                          });
                        }
                      },
                    ),
                  ),

                  SizedBox(height: 24),

                  // My Plans Section
                  Text(
                    "My Plans",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 12),

                  Expanded(
                    child: plans.isEmpty
                        ? Center(
                      child: Text(
                        "No plans yet. Start planning your trip!",
                        style: TextStyle(color: Colors.black),
                      ),
                    )
                        : ListView.builder(
                      itemCount: plans.length,
                      itemBuilder: (context, index) {
                        final plan = plans[index];
                        return Card(
                          color: Colors.white.withOpacity(0.9),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          margin: EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            onTap: () => _viewPlan(index),
                            leading: Icon(
                              plan["done"]
                                  ? Icons.check_circle
                                  : Icons.location_on,
                              color:
                              plan["done"] ? Colors.green : Colors.deepPurple,
                            ),
                            title: Text(
                              plan["title"],
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: plan["done"]
                                    ? Colors.green
                                    : Colors.black,
                              ),
                            ),
                            subtitle: Text("Date: ${plan["date"]}"),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (!plan["done"])
                                  IconButton(
                                    icon: Icon(Icons.done, color: Colors.green),
                                    onPressed: () => _markAsDone(index),
                                  ),
                                IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _deletePlan(index),
                                ),
                                // View button
                                IconButton(
                                  icon: Icon(Icons.visibility, color: Colors.blue),
                                  onPressed: () => _viewPlan(index),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}