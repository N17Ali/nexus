import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/sites/data/datasources/site_remote_data_source.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';
import 'package:nexus/features/sites/domain/repositories/site_repository.dart';

class SiteRepositoryImpl implements SiteRepository {
  final SiteRemoteDataSource remoteDataSource;

  SiteRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Site>>> getSites() async {
    try {
      final sites = await remoteDataSource.getSites();
      return Right(sites);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> createSite(String name) async {
    try {
      await remoteDataSource.createSite(name);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> updateSite(int id, String name) async {
    try {
      await remoteDataSource.updateSite(id, name);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }
}
