import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/production/domain/usecases/get_production_entries.dart';
import 'package:nexus/features/dashboard/presentation/cubit/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetProductionEntries getProductionEntries;

  DashboardCubit({required this.getProductionEntries})
    : super(DashboardInitial());

  Future<void> fetchDashboardData() async {
    emit(DashboardLoading());
    final result = await getProductionEntries(
      const GetProductionEntriesParams(pageNumber: 1, pageSize: 10),
    );

    result.fold((failure) => emit(DashboardError(message: failure.message)), (
      paginatedResult,
    ) {
      if (paginatedResult.items.isEmpty) {
        emit(const DashboardLoaded(entries: []));
      } else {
        emit(DashboardLoaded(entries: paginatedResult.items));
      }
    });
  }

  void reset() {
    emit(DashboardInitial());
  }
}
