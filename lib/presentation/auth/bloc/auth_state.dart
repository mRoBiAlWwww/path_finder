class UserState {
  final String? userId;
  final String? email;
  final String? name;

  const UserState({this.userId, this.email, this.name});

  //dari field diubah menjadi map untuk diteruskan ke toJson
  Map<String, dynamic> toMap() => {
    'userId': userId,
    'email': email,
    'name': name,
  };

  //dari map yg dihasilkan fromJson diubah menjadi field untuk diolah di ui
  factory UserState.fromMap(Map<String, dynamic> map) {
    return UserState(
      userId: map['userId'],
      email: map['email'],
      name: map['name'],
    );
  }
}
