import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';
import 'package:nexus/features/production/domain/usecases/create_production_entry.dart';
import 'package:nexus/features/production/domain/usecases/delete_production_entry.dart';
import 'package:nexus/features/production/domain/usecases/get_production_entries.dart';
import 'package:nexus/features/production/domain/usecases/update_production_entry.dart';
import 'package:nexus/features/production/presentation/cubit/production_state.dart';

class ProductionCubit extends Cubit<ProductionState> {
  final GetProductionEntries getProductionEntries;
  final CreateProductionEntry createProductionEntry;
  final UpdateProductionEntry updateProductionEntry;
  final DeleteProductionEntry deleteProductionEntry;

  ProductionCubit({
    required this.getProductionEntries,
    required this.createProductionEntry,
    required this.updateProductionEntry,
    required this.deleteProductionEntry,
  }) : super(const ProductionState());

  static const int _pageSize = 10;

  Future<void> fetchInitialEntries() async {
    await fetchPage(1);
  }

  Future<void> fetchPage(int pageNumber) async {
    if (state.status == ProductionStatus.loading) return;

    emit(state.copyWith(status: ProductionStatus.loading));

    final result = await getProductionEntries(
      GetProductionEntriesParams(pageNumber: pageNumber, pageSize: _pageSize),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ProductionStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (paginatedResult) => emit(
        state.copyWith(
          status: ProductionStatus.loaded,
          entries: paginatedResult.items,
          page: pageNumber,
          totalPages: paginatedResult.totalPages,
          hasReachedMax: pageNumber >= paginatedResult.totalPages,
        ),
      ),
    );
  }

  Future<void> addEntry(ProductionEntry entry) async {
    final result = await createProductionEntry(entry);

    result.fold(
      (failure) {
        emit(state.copyWith(errorMessage: failure.message));
      },
      (newEntryFromServer) {
        final updatedEntries = [...state.entries, newEntryFromServer];
        emit(
          state.copyWith(
            entries: updatedEntries,
            successMessage: 'رکورد جدید با موفقیت اضافه شد.',
          ),
        );
      },
    );
  }

  Future<void> editEntry(ProductionEntry updatedEntry) async {
    final result = await updateProductionEntry(updatedEntry);

    result.fold(
      (failure) {
        emit(state.copyWith(errorMessage: failure.message));
      },
      (_) {
        final updatedEntries = state.entries.map((entry) {
          return entry.id == updatedEntry.id ? updatedEntry : entry;
        }).toList();
        emit(
          state.copyWith(
            entries: updatedEntries,
            successMessage: 'رکورد با موفقیت ویرایش شد',
          ),
        );
      },
    );
  }

  Future<void> removeEntry(int id) async {
    final result = await deleteProductionEntry(id);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProductionStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        final updatedEntries = List<ProductionEntry>.from(state.entries)
          ..removeWhere((entry) => entry.id == id);

        emit(
          state.copyWith(
            status: ProductionStatus.loaded,
            entries: updatedEntries,
            successMessage: 'رکورد با موفقیت حذف شد',
          ),
        );
      },
    );
  }

  void sort(int columnIndex) {
    if (state.status != ProductionStatus.loaded) return;

    bool ascending = state.sortColumnIndex == columnIndex
        ? !state.sortAscending
        : true;

    final sorted = [...state.entries];

    sorted.sort((a, b) {
      int result;
      switch (columnIndex) {
        case 0:
          result = a.siteName.compareTo(b.siteName);
          break;
        case 1:
          result = (a.year * 100 + a.month).compareTo(b.year * 100 + b.month);
          break;
        case 2:
          result = a.production.compareTo(b.production);
          break;
        case 3:
          result = a.productionPlan.compareTo(b.productionPlan);
          break;
        case 4:
          result = a.feed.compareTo(b.feed);
          break;
        case 5:
          result = a.feedPlan.compareTo(b.feedPlan);
          break;
        default:
          return 0;
      }
      return ascending ? result : -result;
    });

    emit(
      state.copyWith(
        entries: sorted,
        sortColumnIndex: columnIndex,
        sortAscending: ascending,
      ),
    );
  }

  void filter(String query) {
    emit(state.copyWith(filterQuery: query));
  }

  void clearMessages() {
    emit(state.copyWith(successMessage: null, errorMessage: null));
  }

  void reset() {
    emit(const ProductionState());
  }
}
