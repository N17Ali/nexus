import 'package:equatable/equatable.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

enum ProductionStatus { initial, loading, loaded, error }

class _Sentinel {
  const _Sentinel();
}

const _sentinel = _Sentinel();

class ProductionState extends Equatable {
  final ProductionStatus status;
  final List<ProductionEntry> entries;
  final int page;
  final int totalPages;
  final bool hasReachedMax;
  final String? errorMessage;
  final String? successMessage;
  final int? sortColumnIndex;
  final bool sortAscending;
  final String filterQuery;

  const ProductionState({
    this.status = ProductionStatus.initial,
    this.entries = const <ProductionEntry>[],
    this.page = 1,
    this.totalPages = 1,
    this.hasReachedMax = false,
    this.errorMessage,
    this.successMessage,
    this.sortColumnIndex,
    this.sortAscending = true,
    this.filterQuery = '',
  });

  List<ProductionEntry> get filteredEntries {
    if (entries.isEmpty || filterQuery.trim().isEmpty) {
      return List.unmodifiable(entries);
    }

    try {
      final query = filterQuery.toLowerCase().trim();
      return entries.where((entry) {
        return entry.siteName.toLowerCase().contains(query) ||
            entry.year.toString().contains(query) ||
            entry.month.toString().contains(query) ||
            entry.production.toString().contains(query) ||
            entry.productionPlan.toString().contains(query) ||
            entry.feed.toString().contains(query) ||
            entry.feedPlan.toString().contains(query);
      }).toList();
    } catch (e) {
      return List.unmodifiable(entries);
    }
  }

  ProductionState copyWith({
    ProductionStatus? status,
    List<ProductionEntry>? entries,
    int? page,
    int? totalPages,
    bool? hasReachedMax,
    dynamic errorMessage = _sentinel,
    dynamic successMessage = _sentinel,
    int? sortColumnIndex,
    bool? sortAscending,
    String? filterQuery,
  }) {
    return ProductionState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage == _sentinel
          ? this.errorMessage
          : errorMessage as String?,
      successMessage: successMessage == _sentinel
          ? this.successMessage
          : successMessage as String?,
      sortColumnIndex: sortColumnIndex ?? this.sortColumnIndex,
      sortAscending: sortAscending ?? this.sortAscending,
      filterQuery: filterQuery ?? this.filterQuery,
    );
  }

  @override
  List<Object?> get props => [
    status,
    entries,
    page,
    totalPages,
    hasReachedMax,
    errorMessage,
    successMessage,
    sortColumnIndex,
    sortAscending,
    filterQuery,
  ];
}
