import 'package:envios_online/data/repositories/auth/auth_repository.dart';
import 'package:envios_online/data/repositories/auth/auth_repository_dev.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> get providersLocal {
  return [
    ChangeNotifierProvider.value(value: AuthRepositoryDev() as AuthRepository),
  ];
}
