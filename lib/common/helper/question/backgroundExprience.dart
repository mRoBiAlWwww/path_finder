import 'package:path_finder/domain/entities/test/quiz.dart';

//7
final List<QuizQuestion> backgroundExperience = [
  QuizQuestion(
    category: "Pendidikan Terakhir",
    question: "Pendidikan terakhir kamu adalah...",
    options: ["A) SMA/SMK", "B) D3/D4", "C) S1", "D) S2/S3"],
  ),
  QuizQuestion(
    category: "Pengalaman Kerja/Magang",
    question: "Pernah magang atau kerja part-time/full-time?",
    options: [
      "A) Belum pernah",
      "B) 1-3 bulan",
      "C) 3-12 bulan",
      "D) >1 tahun",
    ],
  ),
  QuizQuestion(
    category: "Pengalaman Organisasi",
    question: "Pengalaman organisasi atau kepanitiaan...",
    options: [
      "A) Tidak pernah",
      "B) Member aktif",
      "C) Koordinator/divisi head",
      "D) Pengurus inti/ketua",
    ],
  ),
  QuizQuestion(
    category: "Project/Portfolio",
    question: "Punya project pribadi atau portfolio?",
    options: [
      "A) Belum ada",
      "B) 1-2 project kecil",
      "C) 3-5 project dengan dokumentasi",
      "D) Portfolio lengkap dengan berbagai project",
    ],
  ),
  QuizQuestion(
    category: "Certifications/Courses",
    question: "Sertifikasi atau course online yang pernah diambil?",
    options: [
      "A) Belum pernah",
      "B) 1-2 course",
      "C) 3-5 course dengan sertifikat",
      "D) Banyak course dan sertifikasi professional",
    ],
  ),
  QuizQuestion(
    category: "Preferred Working Hours",
    question: "Preferensi jam kerja kamu...",
    options: [
      "A) Standard 9-5",
      "B) Flexible hours asal 8 jam",
      "C) Shift work (malam/weekend ok)",
      "D) Project-based, deadline-driven",
      "E) Part-time atau flexible schedule",
      "F) No preference",
    ],
  ),
  QuizQuestion(
    category: "Location Preference",
    question: "Preferensi lokasi kerja kamu...",
    options: [
      "A) Work from office",
      "B) Hybrid (2-3 hari office)",
      "C) Mostly remote",
      "D) Fully remote",
      "E) Traveling/field work",
      "F) No preference",
    ],
  ),
];
