import 'package:envios_online/data/repositories/auth/auth_repository.dart';
import 'package:envios_online/utils/result.dart';

class AuthRepositoryDev extends AuthRepository {
  @override
  Future<bool> get isAuthenticated => Future.value(false);

  @override
  Future<Result<void>> login({required String email, required String password}) async {
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> logout() async {
    return const Result.ok(null);
  }
}