import 'package:dartz/dartz.dart';
import 'package:nexus/core/entities/paginated_result.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/data/datasources/production_remote_data_source.dart';
import 'package:nexus/features/production/data/models/production_entry_model.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';

class ProductionRepositoryImpl implements ProductionRepository {
  final ProductionRemoteDataSource remoteDataSource;

  ProductionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PaginatedResult<ProductionEntry>>>
  getProductionEntries(int pageNumber, int pageSize) async {
    try {
      final response = await remoteDataSource.getProductionEntries(
        pageNumber,
        pageSize,
      );
      return Right(
        PaginatedResult(
          items: response.data,
          totalPages: response.meta.totalPages,
          totalItems: response.meta.totalItems,
        ),
      );
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, ProductionEntry>> createProductionEntry(
    ProductionEntry entry,
  ) async {
    try {
      final entryModel = ProductionEntryModel(
        id: entry.id,
        siteId: entry.siteId,
        siteName: entry.siteName,
        year: entry.year,
        month: entry.month,
        production: entry.production,
        productionPlan: entry.productionPlan,
        feed: entry.feed,
        feedPlan: entry.feedPlan,
      );

      final newEntryModel = await remoteDataSource.createProductionEntry(
        entryModel,
      );

      return Right(newEntryModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProductionEntry(
    ProductionEntry entry,
  ) async {
    try {
      final entryModel = ProductionEntryModel(
        id: entry.id,
        siteId: entry.siteId,
        siteName: entry.siteName,
        year: entry.year,
        month: entry.month,
        production: entry.production,
        productionPlan: entry.productionPlan,
        feed: entry.feed,
        feedPlan: entry.feedPlan,
      );
      await remoteDataSource.updateProductionEntry(entryModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProductionEntry(int id) async {
    try {
      await remoteDataSource.deleteProductionEntry(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    }
  }
}
