class UserEntity {
  final String uid;
  final String? name;
  final String? email;
  final String? photoUrl;
  final bool emailVerified;

  const UserEntity({
    required this.uid,
    this.name,
    this.email,
    this.photoUrl,
    this.emailVerified = false,
  });
}