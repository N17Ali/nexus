import 'package:nexus/features/production/data/models/production_entry_model.dart';

class PaginationMetaModel {
  final int totalItems;
  final int totalPages;
  final int currentPage;
  final int pageSize;

  PaginationMetaModel({
    required this.totalItems,
    required this.totalPages,
    required this.currentPage,
    required this.pageSize,
  });

  factory PaginationMetaModel.fromJson(Map<String, dynamic> json) {
    return PaginationMetaModel(
      totalItems: json['totalItems'],
      totalPages: json['totalPages'],
      currentPage: json['currentPage'],
      pageSize: json['pageSize'],
    );
  }
}

class PaginatedProductionResponse {
  final List<ProductionEntryModel> data;
  final PaginationMetaModel meta;

  PaginatedProductionResponse({required this.data, required this.meta});

  factory PaginatedProductionResponse.fromJson(Map<String, dynamic> json) {
    var dataList = json['data'] as List;
    List<ProductionEntryModel> entries = dataList
        .map((i) => ProductionEntryModel.fromJson(i))
        .toList();

    return PaginatedProductionResponse(
      data: entries,
      meta: PaginationMetaModel.fromJson(json['meta']),
    );
  }
}
