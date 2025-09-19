import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:nexus/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:nexus/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, String>> login(
    String username,
    String password,
  ) async {
    try {
      final token = await remoteDataSource.login(username, password);
      await localDataSource.cacheToken(token);
      return Right(token);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Login Failed'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.deleteToken();
      return const Right(null);
    } on CacheException {
      return const Left(CacheFailure('Could not clear token'));
    }
  }

  @override
  Future<String?> getToken() async {
    return await localDataSource.getToken();
  }
}
