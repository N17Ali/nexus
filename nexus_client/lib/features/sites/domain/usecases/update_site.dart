import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/sites/domain/repositories/site_repository.dart';

class UpdateSite {
  final SiteRepository repository;
  UpdateSite(this.repository);

  Future<Either<Failure, void>> call(int id, String name) async {
    return await repository.updateSite(id, name);
  }
}
