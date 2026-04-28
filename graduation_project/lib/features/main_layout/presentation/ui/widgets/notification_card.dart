import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/date_formatter.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
    this.onMarkAsRead,
  });

  final NotificationEntity notification;
  final VoidCallback? onTap;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          childrenPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),

          /// 🔹 Leading Icon
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getIcon(notification.actionType),
              color: AppColors.primary,
              size: 22,
            ),
          ),

          /// 🔹 Title
          title: Text(notification.title, style: AppTextStyles.bodyBold),

          /// 🔹 Unread dot
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isUnread)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(bottom: 6),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),

          /// 🔹 Expanded Content
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(notification.body, style: AppTextStyles.bodySmall),
                const SizedBox(height: 6),
                Text(
                  DateFormatter.format(notification.createdAt),
                  style: AppTextStyles.metadata,
                ),
              ],
            ),
            Row(
              children: [
                if (isUnread)
                  TextButton(
                    onPressed: onMarkAsRead,
                    child: const Text("Mark as read"),
                  ),

                const Spacer(),

                TextButton(onPressed: onTap, child: const Text("Action")),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(NotificationActionType? type) {
    switch (type) {
      case NotificationActionType.property:
        return Icons.home_outlined;
      case NotificationActionType.chatUser:
        return Icons.chat_bubble_outline;
      case NotificationActionType.editProfile:
        return Icons.edit;
      case NotificationActionType.renterDashboard:
      case NotificationActionType.ownerDashboard:
        return Icons.dashboard_outlined;
      default:
        return Icons.notifications_none;
    }
  }
}
