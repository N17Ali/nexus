import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';

class UpdateProductionEntry {
  final ProductionRepository repository;
  UpdateProductionEntry(this.repository);

  Future<Either<Failure, void>> call(ProductionEntry entry) async {
    return await repository.updateProductionEntry(entry);
  }
}
