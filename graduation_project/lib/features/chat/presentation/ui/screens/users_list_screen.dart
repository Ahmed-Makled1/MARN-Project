import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/chat/presentation/ui/screens/chat_user_screen.dart';
import 'package:flutter/material.dart';

class UsersListScreen extends StatelessWidget {
  const UsersListScreen({super.key});

  final List<String> users = const [
    "Ahmed Ahmed",
    "Sara Sara",
    "Ali Ali",
    "Mona Mona",
    "Ahmed Ahmed",
    "Sara Sara",
    "Ali Ali",
    "Mona Mona",
    "Ahmed Ahmed",
    "Sara Sara",
    "Ali Ali",
    "Mona Mona",
    "Ahmed Ahmed",
    "Sara Sara",
    "Ali Ali",
    "Mona Mona",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            SearchWidget(
              hintText: "Search Users",
              onPressed: () {},
              controller: TextEditingController(),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: const EdgeInsets.only(left: 8),
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.primarySoft,
                      child: Icon(Icons.person, color: AppColors.primary),
                    ),
                    title: Text(
                      users[index],
                      style: AppTextStyles.chatUserName,
                    ),
                    subtitle: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "Last message here you are welcome in MARN...",
                            style: AppTextStyles.chatUserSubtitle,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                        Text("10:00 AM", style: AppTextStyles.chatMessageTime),
                      ],
                    ),
                    horizontalTitleGap: 10,
                    trailing: IconButton(
                      icon: const Icon(Icons.notifications_active),
                      onPressed: () {},
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  ChatUserScreen(userName: users[index]),

                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                                const begin = Offset(1.0, 0.0);
                                const end = Offset.zero;
                                final tween = Tween(begin: begin, end: end);
                                final curvedAnimation = CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeInOut,
                                );
                                return SlideTransition(
                                  position: tween.animate(curvedAnimation),
                                  child: child,
                                );
                              },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
