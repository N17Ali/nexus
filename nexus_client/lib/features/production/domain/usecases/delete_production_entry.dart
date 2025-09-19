import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';

class DeleteProductionEntry {
  final ProductionRepository repository;
  DeleteProductionEntry(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteProductionEntry(id);
  }
}
