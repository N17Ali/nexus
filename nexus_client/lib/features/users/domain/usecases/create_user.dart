import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/domain/repositories/user_repository.dart';

class CreateUser {
  final UserRepository repository;
  CreateUser(this.repository);

  Future<Either<Failure, void>> call(User user) async {
    return await repository.createUser(user);
  }
}
