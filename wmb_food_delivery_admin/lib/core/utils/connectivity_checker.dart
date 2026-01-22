import 'package:internet_connection_checker/internet_connection_checker.dart';

class ConnectivityChecker {
  final InternetConnectionChecker _connectionChecker;

  ConnectivityChecker(this._connectionChecker);

  Future<bool> hasConnection() async {
    return await _connectionChecker.hasConnection;
  }
}
