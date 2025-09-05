class User {
  final String id;
  String name;
  String profileImageUrl;
  bool isSignedIn;

  User({
    required this.id,
    required this.name,
    required this.profileImageUrl,
    this.isSignedIn = true,
  });
}
