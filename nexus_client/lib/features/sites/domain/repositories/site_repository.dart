import 'package:dartz/dartz.dart';
import 'package:nexus/core/error/failures.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';

abstract class SiteRepository {
  Future<Either<Failure, List<Site>>> getSites();
  Future<Either<Failure, void>> createSite(String name);
  Future<Either<Failure, void>> updateSite(int id, String name);
}
