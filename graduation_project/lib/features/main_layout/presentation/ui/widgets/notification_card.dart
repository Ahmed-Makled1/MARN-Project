import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/date_formatter.dart';
import 'package:MARN/features/main_layout/domain/entities/notification_entity.dart';
import 'package:MARN/features/main_layout/presentation/state_management/cubit/notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

class NotificationCard extends StatefulWidget {
  const NotificationCard({super.key, required this.notification, this.onTap});

  final NotificationEntity notification;
  final VoidCallback? onTap;

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  late bool isUnread;

  @override
  void initState() {
    super.initState();
    isUnread = !widget.notification.isRead;
  }

  @override
  Widget build(BuildContext context) {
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
              _getIcon(widget.notification.actionType),
              color: AppColors.primary,
              size: 22,
            ),
          ),

          /// 🔹 Title
          title: Text(widget.notification.title, style: AppTextStyles.bodyBold),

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
                Text(widget.notification.body, style: AppTextStyles.bodySmall),
                const SizedBox(height: 6),
                Text(
                  DateFormatter.format(widget.notification.createdAt),
                  style: AppTextStyles.metadata,
                ),
              ],
            ),
            Row(
              children: [
                if (isUnread)
                  TextButton(
                    onPressed: () {
                      context.read<NotificationCubit>().markNotificationAsRead(
                        widget.notification.id,
                      );
                      setState(() {
                        isUnread = false;
                      });
                    },
                    child: Text(LocaleKeys.mainLayoutNotificationsMarkAsRead.tr()),
                  ),

                const Spacer(),

                TextButton(
                  onPressed: widget.onTap,
                  child: Text(LocaleKeys.mainLayoutNotificationsAction.tr()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(EnumItem? actionType) {
    switch (actionType?.name.toLowerCase()) {
      case 'property':
        return Icons.home_outlined;
      case 'chatuser':
        return Icons.chat_bubble_outline;
      case 'editprofile':
        return Icons.edit;
      case 'renterdashboard':
      case 'ownerdashboard':
        return Icons.dashboard_outlined;
      default:
        return Icons.notifications_none;
    }
  }
}
