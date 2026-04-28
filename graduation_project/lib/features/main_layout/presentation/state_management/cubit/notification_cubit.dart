import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';
import 'package:MARN/features/main_layout/domain/repositories/notification_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:meta/meta.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit({required this.notificationRepo})
    : super(NotificationInitial());
  final NotificationRepo notificationRepo;

  void getNotifications() async {
    emit(GetNotificationsLoading());
    final result = await notificationRepo.getNotifications();
    result.fold(
      (failure) {
        emit(GetNotificationsFailure(errorMessage: failure.errorMessage));
      },
      (notifications) {
        emit(GetNotificationsSuccess(notifications: notifications));
      },
    );
  }

  void initAndSyncFCMToken() async {
    final result = await notificationRepo.initAndSyncFCMToken();
    result.fold((failure) {
      emit(GetNotificationsFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }

  void deleteFCMToken() async {
    final result = await notificationRepo.deleteFCMToken();
    result.fold((failure) {
      emit(GetNotificationsFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }
  void handelNotification(void Function(RemoteMessage) handleRemoteMessage) async {
    final result = await notificationRepo.handelNotification(handleRemoteMessage);
    result.fold((failure) {
      emit(GetNotificationsFailure(errorMessage: failure.errorMessage));
    }, (_) {});
  }
}
