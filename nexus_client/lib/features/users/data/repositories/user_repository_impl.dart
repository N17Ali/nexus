import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/users/data/datasources/user_remote_data_source.dart';
import 'package:nexus/features/users/data/models/user_model.dart';
import 'package:nexus/features/users/domain/entities/user.dart';
import 'package:nexus/features/users/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<User>>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsers();
      return Right(users);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> createUser(User user) async {
    try {
      final userModel = UserModel(
        id: user.id,
        userName: user.userName,
        password: user.password,
        permissions: user.permissions,
        isActive: user.isActive,
      );
      await remoteDataSource.createUser(userModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> updateUser(User user) async {
    try {
      final userModel = UserModel(
        id: user.id,
        userName: user.userName,
        password: user.password,
        permissions: user.permissions,
        isActive: user.isActive,
      );
      await remoteDataSource.updateUser(userModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getAllPermissions() async {
    try {
      final permissions = await remoteDataSource.getAllPermissions();
      return Right(permissions);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }
}
