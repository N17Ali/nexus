import 'package:equatable/equatable.dart';

class ProductionEntry extends Equatable {
  final int id;
  final int siteId;
  final String siteName;
  final int year;
  final int month;
  final double production;
  final double productionPlan;
  final double feed;
  final double feedPlan;

  const ProductionEntry({
    required this.id,
    required this.siteId,
    required this.siteName,
    required this.year,
    required this.month,
    required this.production,
    required this.productionPlan,
    required this.feed,
    required this.feedPlan,
  });

  ProductionEntry copyWith({
    int? id,
    int? siteId,
    String? siteName,
    int? year,
    int? month,
    double? production,
    double? productionPlan,
    double? feed,
    double? feedPlan,
  }) {
    return ProductionEntry(
      id: id ?? this.id,
      siteId: siteId ?? this.siteId,
      siteName: siteName ?? this.siteName,
      year: year ?? this.year,
      month: month ?? this.month,
      production: production ?? this.production,
      productionPlan: productionPlan ?? this.productionPlan,
      feed: feed ?? this.feed,
      feedPlan: feedPlan ?? this.feedPlan,
    );
  }

  @override
  List<Object?> get props => [
    id,
    siteId,
    siteName,
    year,
    month,
    production,
    productionPlan,
    feed,
    feedPlan,
  ];
}
