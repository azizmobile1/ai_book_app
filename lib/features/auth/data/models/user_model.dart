
import 'package:ai_book_app/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.uid,
    required super.email,
  });

  factory UserModel.fromFromFirebaseUser(dynamic user) {
    return UserModel(
      uid: user['uid'],
      email: user['email'],
    );
  }
}