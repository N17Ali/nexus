import 'package:dartz/dartz.dart';
import 'package:nexus/core/entities/paginated_result.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

abstract class ProductionRepository {
  Future<Either<Failure, PaginatedResult<ProductionEntry>>>
  getProductionEntries(int pageNumber, int pageSize);
  Future<Either<Failure, ProductionEntry>> createProductionEntry(
    ProductionEntry entry,
  );
  Future<Either<Failure, void>> updateProductionEntry(ProductionEntry entry);
  Future<Either<Failure, void>> deleteProductionEntry(int id);
}
