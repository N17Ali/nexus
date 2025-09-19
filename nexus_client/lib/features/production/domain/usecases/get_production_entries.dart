import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:nexus/core/entities/paginated_result.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';

class GetProductionEntries {
  final ProductionRepository repository;
  GetProductionEntries(this.repository);

  Future<Either<Failure, PaginatedResult<ProductionEntry>>> call(
    GetProductionEntriesParams params,
  ) async {
    return await repository.getProductionEntries(
      params.pageNumber,
      params.pageSize,
    );
  }
}

class GetProductionEntriesParams extends Equatable {
  final int pageNumber;
  final int pageSize;

  const GetProductionEntriesParams({
    required this.pageNumber,
    required this.pageSize,
  });

  @override
  List<Object?> get props => [pageNumber, pageSize];
}
