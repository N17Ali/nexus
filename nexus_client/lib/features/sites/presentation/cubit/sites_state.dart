import 'package:equatable/equatable.dart';
import 'package:nexus/features/sites/domain/entities/site.dart';

abstract class SitesState extends Equatable {
  final List<Site> sites;

  const SitesState({this.sites = const []});

  @override
  List<Object?> get props => [sites];
}

class SitesInitial extends SitesState {
  const SitesInitial();
}

class SitesLoading extends SitesState {
  const SitesLoading({super.sites});
}

class SitesLoaded extends SitesState {
  final String? successMessage;

  const SitesLoaded({required super.sites, this.successMessage});

  @override
  List<Object?> get props => [sites, successMessage];
}

class SitesError extends SitesState {
  final String message;

  const SitesError({required this.message, super.sites});

  @override
  List<Object?> get props => [message, sites];
}
