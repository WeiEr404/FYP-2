import 'package:flutter/material.dart';
import 'gemini_api.dart';
import 'result_screen.dart';

class TravelFormScreen extends StatefulWidget {
  final String location; // From search screen

  const TravelFormScreen({Key? key, required this.location}) : super(key: key);

  @override
  State<TravelFormScreen> createState() => _TravelFormScreenState();
}

class _TravelFormScreenState extends State<TravelFormScreen> {
  final _formKey = GlobalKey<FormState>();

  int adults = 1;
  int children = 0;
  int days = 1;
  String budget = "Low";

  bool isLoading = false;

  Future<void> _generatePlan() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    setState(() => isLoading = true);

    final prompt = """
Create a comprehensive travel plan for ${widget.location} with CLEAR, WELL-STRUCTURED TEXT. Do NOT use markdown tables or complex formatting.

DESTINATION: ${widget.location}
TRAVELERS: ${adults} adult(s), ${children} child(ren)
DURATION: ${days} day(s)
BUDGET: $budget level

Please structure the response with clear sections:

1. TRIP OVERVIEW
- Destination: ${widget.location}
- Duration: ${days} days
- Budget Level: $budget
- Best Time to Visit: [Provide specific months or seasons]
- Main Attractions: [List 3-5 key attractions]

2. DAILY ITINERARY
For each day, provide a clear schedule:

DAY 1:
MORNING (8AM-12PM):
• Activity: [Detailed description]
• Location: [Specific place]
• Cost: [Estimated cost]
• Tips: [Practical advice]

AFTERNOON (12PM-5PM):
• Activity: [Detailed description]
• Location: [Specific place]
• Cost: [Estimated cost]
• Tips: [Practical advice]

3. BUDGET BREAKDOWN
- Accommodation: [Estimated cost] - [Money-saving tips]
- Transportation: [Estimated cost] - [Money-saving tips]
- Food: [Estimated cost] - [Money-saving tips]
- Activities: [Estimated cost] - [Money-saving tips]
- Total Estimated: [Total amount]

4. ESSENTIAL INFORMATION
- Transportation Options: [Details]
- Local Customs: [Important notes]
- Safety Tips: [Advice]
- Packing Suggestions: [What to bring]

Use clear bullet points and simple formatting. Avoid complex tables or markdown.
""";

    try {
      final reply = await GeminiApi().sendMessage(prompt);

      if (!mounted) return;

      // Navigate to ResultScreen and wait for it to return
      final result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(plan: reply, location: widget.location),
        ),
      );

      // If user saved the plan from ResultScreen, return it to SearchScreen
      if (result != null && result is bool) {
        if (result == true) {
          Navigator.pop(context, {
            'title': widget.location,
            'date': DateTime.now().toString().substring(0, 10),
            'plan': reply,
            'done': false,
          });
        } else {
          // If user chose to delete, just go back without saving
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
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
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Custom App Bar
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFF0097A7).withOpacity(0.95),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Plan Trip: ${widget.location}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // Form Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                initialValue: adults.toString(),
                                decoration: InputDecoration(
                                  labelText: "Adults",
                                  labelStyle: TextStyle(color: Colors.black87),
                                  prefixIcon: Icon(Icons.person, color: Color(0xFF0097A7)),
                                  filled: true,
                                  fillColor: Colors.grey[100],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                onSaved: (v) => adults = int.parse(v!),
                                validator: (v) =>
                                (v == null || v.isEmpty) ? "Enter adults" : null,
                              ),
                              SizedBox(height: 16),
                              TextFormField(
                                initialValue: children.toString(),
                                decoration: InputDecoration(
                                  labelText: "Children",
                                  labelStyle: TextStyle(color: Colors.black87),
                                  prefixIcon: Icon(Icons.child_care, color: Color(0xFF0097A7)),
                                  filled: true,
                                  fillColor: Colors.grey[100],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                onSaved: (v) => children = int.parse(v!),
                                validator: (v) =>
                                (v == null || v.isEmpty) ? "Enter children" : null,
                              ),
                              SizedBox(height: 16),
                              TextFormField(
                                initialValue: days.toString(),
                                decoration: InputDecoration(
                                  labelText: "Number of Days",
                                  labelStyle: TextStyle(color: Colors.black87),
                                  prefixIcon: Icon(Icons.calendar_today, color: Color(0xFF0097A7)),
                                  filled: true,
                                  fillColor: Colors.grey[100],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                onSaved: (v) => days = int.parse(v!),
                                validator: (v) =>
                                (v == null || v.isEmpty) ? "Enter days" : null,
                              ),
                              SizedBox(height: 16),
                              DropdownButtonFormField<String>(
                                value: budget,
                                items: ["Low", "Medium", "High"]
                                    .map((b) => DropdownMenuItem(
                                    value: b,
                                    child: Text(b, style: TextStyle(color: Colors.black87))
                                ))
                                    .toList(),
                                onChanged: (v) => setState(() => budget = v!),
                                decoration: InputDecoration(
                                  labelText: "Budget Level",
                                  labelStyle: TextStyle(color: Colors.black87),
                                  prefixIcon: Icon(Icons.attach_money, color: Color(0xFF0097A7)),
                                  filled: true,
                                  fillColor: Colors.grey[100],
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                dropdownColor: Colors.grey[100],
                              ),
                              SizedBox(height: 24),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: isLoading ? null : _generatePlan,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFF0097A7),
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: isLoading
                                      ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : Text(
                                    "Generate Plan",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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