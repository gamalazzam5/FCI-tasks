class User {
  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.imageUrl,
  });

  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String imageUrl;

  String get fullName => '$firstName $lastName';
}
