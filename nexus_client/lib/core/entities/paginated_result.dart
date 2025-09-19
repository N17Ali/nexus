import 'package:equatable/equatable.dart';

class PaginatedResult<T> extends Equatable {
  final List<T> items;
  final int totalPages;
  final int totalItems;

  const PaginatedResult({
    required this.items,
    required this.totalPages,
    required this.totalItems,
  });

  @override
  List<Object?> get props => [items, totalPages, totalItems];
}
