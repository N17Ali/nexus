import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/domain/repositories/user_repository.dart';

class GetUsers {
  final UserRepository repository;
  GetUsers(this.repository);

  Future<Either<Failure, List<User>>> call() async {
    return await repository.getUsers();
  }
}
