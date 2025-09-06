class CareerPopular {
  final String nama;
  final String gajiPerbulanJt; // format range: "15-25"
  final String bidang;
  final List<String> keyword;
  final List<String> skillSet;

  const CareerPopular({
    required this.nama,
    required this.gajiPerbulanJt,
    required this.bidang,
    required this.keyword,
    required this.skillSet,
  });
}
