class IdentityState {
  final String? bidang;
  final String? skill;
  final String? target;

  const IdentityState({this.bidang, this.skill, this.target});

  //dari field diubah menjadi map untuk diteruskan ke toJson
  Map<String, dynamic> toMap() => {
    'bidang': bidang,
    'skill': skill,
    'target': target,
  };

  //dari map yg dihasilkan fromJson diubah menjadi field untuk diolah di ui
  factory IdentityState.fromMap(Map<String, dynamic> map) {
    return IdentityState(
      bidang: map['bidang'],
      skill: map['skill'],
      target: map['target'],
    );
  }
}
