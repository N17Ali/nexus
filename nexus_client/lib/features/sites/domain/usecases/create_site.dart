import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/sites/domain/repositories/site_repository.dart';

class CreateSite {
  final SiteRepository repository;
  CreateSite(this.repository);

  Future<Either<Failure, void>> call(String name) async {
    return await repository.createSite(name);
  }
}
