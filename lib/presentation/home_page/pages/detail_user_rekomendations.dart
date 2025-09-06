import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/home_page/bloc/home_state.dart';

class DetailRecommendationsPage extends StatelessWidget {
  final int userProfileIndex;

  const DetailRecommendationsPage({super.key, required this.userProfileIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Career Recommendations")),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.results.isEmpty) {
            return Center(child: Text("No recommendations available"));
          }

          final recommendations =
              state.results[userProfileIndex].recommendations;

          if (recommendations.isEmpty) {
            return Center(child: Text("No recommendations for this profile"));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: recommendations.length,
            itemBuilder: (context, index) {
              final rec = recommendations[index];
              return Card(
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rec.careerPath,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text("Compatibility: ${rec.compatibilityScore}%"),
                      Text("Reasoning: ${rec.reasoning}"),
                      Text("Skill Gaps: ${rec.skillGaps.join(", ")}"),
                      Text("Roadmap: ${rec.roadmap.join(" → ")}"),
                      Text("keywords: ${rec.keywords.join(" → ")}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
