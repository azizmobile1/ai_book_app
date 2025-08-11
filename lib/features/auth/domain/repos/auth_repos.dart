
import 'package:ai_book_app/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepos {
  Future<UserEntity> register(String email, String password);
}