import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(String username, String password);
  Future<Either<Failure, void>> logout();
  Future<String?> getToken();
}
