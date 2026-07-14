import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/institution_detail_repository.dart';
import '../state/institution_detail_state.dart';

final institutionDetailControllerProvider =
    NotifierProvider.family<
      InstitutionDetailController,
      InstitutionDetailState,
      String
    >(InstitutionDetailController.new);

class InstitutionDetailController extends FamilyNotifier<InstitutionDetailState, String> {
  @override
  InstitutionDetailState build(String arg) {
    Future.microtask(() => load(arg));
    return const InstitutionDetailState(loading: true);
  }

  Future<void> load(String id) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final institution = await ref
          .read(institutionDetailRepositoryProvider)
          .getInstitutionById(id)
          .timeout(const Duration(seconds: 5));
      state = state.copyWith(loading: false, data: institution);
    } on InstitutionDetailRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } on TimeoutException {
      state = state.copyWith(
        loading: false,
        error: 'Institution details timed out. Please retry.',
      );
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Unexpected detail error.');
    }
  }

  void selectTab(String tab) {
    state = state.copyWith(selectedTab: tab);
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query, page: 1);
  }

  void filter(String filter) {
    state = state.copyWith(filter: filter, page: 1);
  }
}
