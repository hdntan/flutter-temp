import '../entities/user.dart';
import '../../../../core/utils/result.dart';

abstract class AuthRepository {
  Future<Result<User>> login(String email, String password);
  Future<Result<User>> register(String email, String password, String name);
  Future<Result<void>> logout();
  Future<Result<User?>> currentUser();
  Future<Result<void>> refresh();
  Future<Result<void>> forgotPassword(String email);
}
