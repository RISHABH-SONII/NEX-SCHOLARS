import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/notification_model.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(false) bool loading,
    String? error,
    @Default(<NotificationModel>[]) List<NotificationModel> data,
    NotificationModel? selectedNotification,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('timestamp') String sortBy,
    @Default(true) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _NotificationsState;
}
