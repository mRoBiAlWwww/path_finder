import 'package:path_finder/common/helper/question/backgroundExprience.dart';
import 'package:path_finder/common/helper/question/careerQuestion.dart';
import 'package:path_finder/common/helper/question/skillQuestion.dart';
import 'package:path_finder/common/helper/question/softSkillQuestion.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_cubit.dart';
import 'package:path_finder/service_locator.dart';

String buildPrompt(List<String> userAnswers) {
  final buffer = StringBuffer();
  final userIdentity = sl<IdentityCubit>().state;

  buffer.writeln(
    "Saya ingin melakukan analisis kesiapan karir untuk seorang individu. Informasi yang tersedia adalah:",
  );
  buffer.writeln();
  buffer.writeln("1. Bidang yang diminati: ${userIdentity.bidang}");
  buffer.writeln("2. Skill yang dimiliki: ${userIdentity.skill}");
  (userIdentity.target != null
      ? buffer.writeln("3. Target karir: ${userIdentity.target}")
      : null);
  buffer.writeln();
  buffer.writeln("Tugasmu adalah:");
  buffer.writeln(
    "- Menilai seberapa siap individu ini untuk memasuki bidang karir yang diminati.",
  );
  buffer.writeln(
    "- Mengidentifikasi kekuatan dan kelemahan berdasarkan skill dan hasil kuis.",
  );
  buffer.writeln(
    "- Memberikan rekomendasi konkret untuk meningkatkan kesiapan karir, termasuk pengembangan skill, pengalaman yang perlu dicari, dan langkah strategis untuk mencapai target karir.",
  );
  buffer.writeln(
    "- Berikan analisis yang terstruktur, jelas, dan mudah dipahami, dengan pembagian bagian seperti Kesiapan Karir, Kekuatan, Area untuk Ditingkatkan, dan Rekomendasi Langkah Berikutnya.",
  );
  buffer.writeln();
  buffer.writeln(
    "Gunakan bahasa profesional dan suportif, sehingga individu merasa diarahkan, bukan dinilai.",
  );
  buffer.writeln("Serta analisis jawaban user untuk beberapa soal berikut:\n");

  int answerIndex = 0;

  for (int i = 0; i < careerQuestions.length; i++) {
    buffer.writeln("Soal ${i + 1}: ${careerQuestions[i].question}");
    buffer.writeln("Jawaban: ${userAnswers[answerIndex]}\n");
    answerIndex++;
  }

  for (int i = 0; i < skillQuestions.length; i++) {
    buffer.writeln("Soal ${i + 1}: ${skillQuestions[i].question}");
    buffer.writeln("Jawaban: ${userAnswers[answerIndex]}\n");
    answerIndex++;
  }

  for (int i = 0; i < backgroundExperience.length; i++) {
    buffer.writeln("Soal ${i + 1}: ${softSkillQuestions[i].question}");
    buffer.writeln("Jawaban: ${userAnswers[answerIndex]}\n");
    answerIndex++;
  }

  buffer.writeln("""
Buat output **hanya dalam format JSON** dengan struktur berikut:

{
  "user_profile": {
    "primary_interests": ["..."],
    "skill_strengths": ["..."],
    "skill_gaps": ["..."],
    "work_style": "...",
    "risk_tolerance": "...",
    "career_stage": "..."
  },
  "recommendations": [
    {
      "career_path": "...",
      "compatibility_score": 0-100,
      "reasoning": "...",
      "skill_gaps": ["..."],
      "roadmap": ["..."],
      "keywords":["..."]
    }
  ]
}
- perlu di ingat bahwa dalam recommendations harus berisi lebih dari satu map/json bisa dua atau lebih
- Jangan sertakan teks apapun di luar JSON.
- Isi semua field sesuai data pengguna.
- Skill_strengths dan skill_gaps harus relevan dengan input.
- Compatibility_score harus angka antara 0-100.
""");
  print("itulohh");
  buffer.writeln("Jawaban: ${userAnswers[69]}");
  return buffer.toString();
}
