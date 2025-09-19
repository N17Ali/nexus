import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/sites/domain/usecases/create_site.dart';
import 'package:nexus/features/sites/domain/usecases/get_sites.dart';
import 'package:nexus/features/sites/domain/usecases/update_site.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_state.dart';

class SitesCubit extends Cubit<SitesState> {
  final GetSites getSites;
  final CreateSite createSite;
  final UpdateSite updateSite;

  SitesCubit({
    required this.getSites,
    required this.createSite,
    required this.updateSite,
  }) : super(const SitesInitial());

  Future<void> fetchSites({String? message}) async {
    emit(SitesLoading(sites: state.sites));
    final result = await getSites();
    result.fold(
      (failure) =>
          emit(SitesError(message: failure.message, sites: state.sites)),
      (sites) => emit(SitesLoaded(sites: sites, successMessage: message)),
    );
  }

  Future<void> addSite(String name) async {
    final previousSites = state.sites;
    emit(SitesLoading(sites: previousSites));
    final result = await createSite(name);
    result.fold(
      (failure) =>
          emit(SitesError(message: failure.message, sites: previousSites)),
      (_) => fetchSites(message: 'سایت جدید با موفقیت اضافه شد.'),
    );
  }

  Future<void> editSite(int id, String name) async {
    final previousSites = state.sites;
    emit(SitesLoading(sites: previousSites));
    final result = await updateSite(id, name);
    result.fold(
      (failure) =>
          emit(SitesError(message: failure.message, sites: previousSites)),
      (_) => fetchSites(message: 'سایت با موفقیت ویرایش شد.'),
    );
  }

  void reset() {
    emit(const SitesInitial());
  }
}
