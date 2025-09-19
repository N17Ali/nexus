import 'package:dio/dio.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/features/sites/data/models/site_model.dart';

abstract class SiteRemoteDataSource {
  Future<List<SiteModel>> getSites();
  Future<void> createSite(String name);
  Future<void> updateSite(int id, String name);
}

class SiteRemoteDataSourceImpl implements SiteRemoteDataSource {
  final Dio dio;

  SiteRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<SiteModel>> getSites() async {
    try {
      final response = await dio.get('/sites');
      return (response.data as List)
          .map((site) => SiteModel.fromJson(site))
          .toList();
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }

  @override
  Future<void> createSite(String name) async {
    try {
      await dio.post('/sites', data: {'name': name});
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }

  @override
  Future<void> updateSite(int id, String name) async {
    try {
      await dio.put('/sites/$id', data: {'id': id, 'name': name});
    } on DioException catch (e) {
      if (e.error is ServerException) {
        throw e.error as ServerException;
      }
      throw ServerException(
        message: 'خطایی رخ داده است. لطفاً دوباره تلاش کنید',
      );
    }
  }
}
