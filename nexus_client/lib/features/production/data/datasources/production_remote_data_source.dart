import 'package:dio/dio.dart';
import 'package:nexus/core/error/exceptions.dart';
import 'package:nexus/features/production/data/models/paginated_production_response_model.dart';
import 'package:nexus/features/production/data/models/production_entry_model.dart';

abstract class ProductionRemoteDataSource {
  Future<PaginatedProductionResponse> getProductionEntries(
    int pageNumber,
    int pageSize,
  );
  Future<ProductionEntryModel> createProductionEntry(
    ProductionEntryModel entry,
  );
  Future<void> updateProductionEntry(ProductionEntryModel entry);
  Future<void> deleteProductionEntry(int id);
}

class ProductionRemoteDataSourceImpl implements ProductionRemoteDataSource {
  final Dio dio;

  ProductionRemoteDataSourceImpl({required this.dio});

  @override
  Future<PaginatedProductionResponse> getProductionEntries(
    int pageNumber,
    int pageSize,
  ) async {
    try {
      final response = await dio.get(
        '/production-entries',
        queryParameters: {'PageNumber': pageNumber, 'PageSize': pageSize},
      );
      return PaginatedProductionResponse.fromJson(response.data);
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
  Future<ProductionEntryModel> createProductionEntry(
    ProductionEntryModel entry,
  ) async {
    try {
      var response = await dio.post(
        '/production-entries',
        data: entry.toJson(),
      );
      return ProductionEntryModel.fromJson(response.data);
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
  Future<void> updateProductionEntry(ProductionEntryModel entry) async {
    try {
      await dio.put('/production-entries/${entry.id}', data: entry.toJson());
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
  Future<void> deleteProductionEntry(int id) async {
    try {
      await dio.delete('/production-entries/$id');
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
