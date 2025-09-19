import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';

class CreateProductionEntry {
  final ProductionRepository repository;
  CreateProductionEntry(this.repository);

  Future<Either<Failure, ProductionEntry>> call(ProductionEntry entry) async {
    return await repository.createProductionEntry(entry);
  }
}
