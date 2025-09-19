import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/auth/domain/repositories/auth_repository.dart';

class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<Either<Failure, String>> call(LoginParams params) async {
    return await repository.login(params.userName, params.password);
  }
}

class LoginParams extends Equatable {
  final String userName;
  final String password;

  const LoginParams({required this.userName, required this.password});

  @override
  List<Object?> get props => [userName, password];
}
