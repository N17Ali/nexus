import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/users/domain/repositories/user_repository.dart';

class GetAllPermissions {
  final UserRepository repository;
  GetAllPermissions(this.repository);

  Future<Either<Failure, List<String>>> call() async {
    return await repository.getAllPermissions();
  }
}
