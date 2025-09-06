import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/home_page/bloc/home_state.dart';
import 'package:path_finder/presentation/home_page/pages/detail_user_rekomendations.dart';

class DetailUserProfilePage extends StatelessWidget {
  const DetailUserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Profiles")),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.results.isEmpty) {
            return Center(child: Text("No user profiles available"));
          }

          print(state.results.length);
          final userProfiles = state.results.map((e) => e.userProfile).toList();

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: userProfiles.length,
            itemBuilder: (context, index) {
              final profile = userProfiles[index];

              return Card(
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Profile ${index + 1}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Primary Interests: ${profile.primaryInterests.join(", ")}",
                      ),
                      Text(
                        "Skill Strengths: ${profile.skillStrengths.join(", ")}",
                      ),
                      Text("Skill Gaps: ${profile.skillGaps.join(", ")}"),
                      Text("Work Style: ${profile.workStyle}"),
                      Text("Risk Tolerance: ${profile.riskTolerance}"),
                      Text("Career Stage: ${profile.careerStage}"),
                      SizedBox(height: 8),
                      // Tombol untuk lihat rekomendasi
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailRecommendationsPage(
                                userProfileIndex: index,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "Lihat Rekomendasi",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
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
