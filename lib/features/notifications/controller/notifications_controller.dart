import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/notification_model.dart';
import '../repositories/notifications_repository.dart';
import '../state/notifications_state.dart';

final notificationsControllerProvider =
    NotifierProvider<NotificationsController, NotificationsState>(
      NotificationsController.new,
    );

class NotificationsController extends Notifier<NotificationsState> {
  @override
  NotificationsState build() {
    Future.microtask(load);
    return const NotificationsState(loading: true);
  }

  List<NotificationModel> get filteredData {
    final query = state.searchQuery.toLowerCase();
    return state.data.where((item) {
      final matchesSearch =
          query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.body.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);
      final matchesFilter =
          state.filter == 'All' ||
          (state.filter == 'Unread' && !item.read) ||
          (state.filter == 'Read' && item.read) ||
          item.category == state.filter;
      return matchesSearch && matchesFilter;
    }).toList();
  }

  Map<String, List<NotificationModel>> get groupedData {
    final groups = <String, List<NotificationModel>>{};
    for (final item in filteredData) {
      groups.putIfAbsent(item.group, () => []).add(item);
    }
    return groups;
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(notificationsRepositoryProvider)
          .loadNotifications();
      state = state.copyWith(
        loading: false,
        data: data,
        selectedNotification: data.isEmpty ? null : data.first,
      );
    } on NotificationsRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected notification error.',
      );
    }
  }

  void search(String query) =>
      state = state.copyWith(searchQuery: query, page: 1);
  void setFilter(String filter) =>
      state = state.copyWith(filter: filter, page: 1);
  void select(NotificationModel item) =>
      state = state.copyWith(selectedNotification: item);

  void markSelectedRead() {
    final selected = state.selectedNotification;
    if (selected == null) return;
    final updated = state.data
        .map(
          (item) => item.id == selected.id ? item.copyWith(read: true) : item,
        )
        .toList();
    state = state.copyWith(
      data: updated,
      selectedNotification: selected.copyWith(read: true),
    );
  }
}
