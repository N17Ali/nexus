import 'package:nexus/features/production/domain/entities/production_entry.dart';

class ProductionEntryModel extends ProductionEntry {
  const ProductionEntryModel({
    required super.id,
    required super.siteId,
    required super.siteName,
    required super.year,
    required super.month,
    required super.production,
    required super.productionPlan,
    required super.feed,
    required super.feedPlan,
  });

  factory ProductionEntryModel.fromJson(Map<String, dynamic> json) {
    return ProductionEntryModel(
      id: json['id'],
      siteId: json['siteId'],
      siteName: json['siteName'] ?? '',
      year: json['year'],
      month: json['month'],
      production: (json['production'] as num).toDouble(),
      productionPlan: (json['productionPlan'] as num).toDouble(),
      feed: (json['feed'] as num).toDouble(),
      feedPlan: (json['feedPlan'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'siteId': siteId,
      'year': year,
      'month': month,
      'production': production,
      'productionPlan': productionPlan,
      'feed': feed,
      'feedPlan': feedPlan,
    };
  }
}
