import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiApi {
  final String apiKey = "AIzaSyAHoY10azELYL986vG1ymrYoasmWnLi-V4"; // <-- Replace with your key
  final String baseUrl = "https://generativelanguage.googleapis.com/v1beta/models";

  Future<String> sendMessage(String userMessage) async {
    final url = Uri.parse(
        "$baseUrl/gemini-1.5-flash:generateContent?key=$apiKey");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": userMessage}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["candidates"][0]["content"]["parts"][0]["text"];
    } else {
      throw Exception("Failed to get response: ${response.body}");
    }
  }
}
