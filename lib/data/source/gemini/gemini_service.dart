import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_finder/common/helper/build_prompt.dart';
import 'package:path_finder/common/helper/build_prompt_career.dart';
import 'package:path_finder/data/model/gemini/career_popular.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';

abstract class GeminiService {
  Future<Either> postPrompt(List<String> answers);
  Future<Either> postPromptPopularCareer();
}

class GeminiServiceImpl extends GeminiService {
  final String apiKey;
  final http.Client client;

  GeminiServiceImpl({required this.apiKey, required this.client});

  String cleanJson(String text) {
    text = text.trim();

    final start = text.indexOf('{');
    final end = text.lastIndexOf('}');
    if (start == -1 || end == -1) {
      throw FormatException("Cannot find JSON object in AI output");
    }

    final jsonContent = text.substring(start, end + 1);
    return jsonContent;
  }

  @override
  Future<Either> postPrompt(List<String> answers) async {
    try {
      final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent",
      );
      final promptText = buildPrompt(answers);
      final response = await client.post(
        url,
        headers: {"Content-Type": "application/json", "X-goog-api-key": apiKey},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": promptText},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data["candidates"][0]["content"]["parts"][0]["text"];
        final cleanedText = cleanJson(text);
        print("Raw AI output: $text");
        print("Cleaned AI output: $cleanedText");

        final parsedJson = jsonDecode(cleanedText);

        final result = ResultTest.fromJson(parsedJson);

        return Right(result);
      } else {
        debugPrint("API Error ${response.statusCode}: ${response.body}");
        return Left("Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      debugPrint("Exception: $e");
      return Left("Exception: $e");
    }
  }

  @override
  Future<Either> postPromptPopularCareer() async {
    try {
      final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent",
      );
      final promptText = buildPromptCareer();
      final response = await client.post(
        url,
        headers: {"Content-Type": "application/json", "X-goog-api-key": apiKey},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": promptText},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data["candidates"][0]["content"]["parts"][0]["text"];
        final cleanedText = cleanJson(text);
        print("AI mentah: $text");
        print("AI mateng: $cleanedText");

        final parsedJson = jsonDecode(cleanedText);

        final result = CareerPopularModel.fromJson(parsedJson);

        return Right(result);
      } else {
        print("error lekk");
        print("API Error ${response.statusCode}: ${response.body}");
        return Left("Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      debugPrint("Exception: $e");
      return Left("Exception: $e");
    }
  }
}
