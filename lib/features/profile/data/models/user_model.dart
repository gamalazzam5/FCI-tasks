import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.imageUrl,
  });

  factory UserModel.fromJson(Object? json) {
    if (json case {
      'id': final int id,
      'firstName': final String firstName,
      'lastName': final String lastName,
      'email': final String email,
      'image': final String imageUrl,
    }) {
      return UserModel(
        id: id,
        firstName: firstName,
        lastName: lastName,
        email: email,
        imageUrl: imageUrl,
      );
    }

    throw const FormatException('Invalid user JSON');
  }
}
