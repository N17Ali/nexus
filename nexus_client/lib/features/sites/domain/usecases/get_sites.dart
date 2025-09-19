import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';
import 'package:nexus/features/sites/domain/repositories/site_repository.dart';

class GetSites {
  final SiteRepository repository;
  GetSites(this.repository);

  Future<Either<Failure, List<Site>>> call() async {
    return await repository.getSites();
  }
}
