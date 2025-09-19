import 'package:equatable/equatable.dart';
import 'package:nexus/features/production/domain/entities/production_entry.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<ProductionEntry> entries;
  const DashboardLoaded({required this.entries});

  @override
  List<Object> get props => [entries];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError({required this.message});

  @override
  List<Object> get props => [message];
}
