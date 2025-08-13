import 'package:envios_online/data/repositories/auth/auth_repository.dart';
import 'package:envios_online/utils/command.dart';
import 'package:envios_online/utils/result.dart';
import 'package:logging/logging.dart';

class LoginViewModel {

  LoginViewModel({required AuthRepository repository})
    : _repository = repository {
    login = Command1<void, (String email, String password)>(_login);
  }

  final AuthRepository _repository;
  final _log = Logger('LoginViewModel');

  late Command1 login;

  Future<Result<void>> _login((String, String) credentials) async {
    final (email, password) = credentials;

    final result = await _repository.login(email: email, password: password);

    if (result is Error<void>) {
      _log.warning("Login failed! ${result.error}");
    }

    return result;
  }
}
