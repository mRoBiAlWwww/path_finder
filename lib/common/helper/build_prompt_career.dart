String buildPromptCareer() {
  return '''
Buatkan saya 20 daftar karir terpopuler saat ini dalam bentuk array JSON.
Setiap elemen dalam array harus memiliki key:

1. "nama" → string (nama karir, misalnya "Data Scientist")
2. "gaji_perbulan_jt" → string (rata-rata gaji per bulan dalam juta rupiah, misalnya "15-25")
3. "bidang" → string (misalnya "Teknologi", "Kesehatan", "Bisnis")
4. "keyword" → array of string (kata kunci yang relevan dengan karir tersebut)
5. "skill_set" → array of string (skill yang dibutuhkan untuk karir tersebut)

Ketentuan format:
- Hanya keluarkan array JSON yang valid, tanpa teks penjelas di luar JSON.
- Pastikan kutip menggunakan double quotes pada semua key dan value string.
- Pastikan jumlah item tepat 20 dan tidak ada duplikasi "nama".
''';
}
