class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    this.photoUrl,
  });

  final String name, email;
  final String? photoUrl;
}
