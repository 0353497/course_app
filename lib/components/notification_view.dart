import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NotificationListTile(
            title: "Succesful purchase!",
            icon: Icon(Icons.credit_card, color: Color(0xffFF6905)),
            iconBackgroundColor: Color(0xffFFEBF0),
            notificationDate: DateTime.now(),
          ),
          NotificationListTile(
            title: "Congratulations on completing the Flutter Course!",
            icon: Icon(Icons.credit_card, color: Get.theme.colorScheme.primary),
            iconBackgroundColor: Get.theme.colorScheme.tertiary,
            notificationDate: DateTime.now(),
          ),
          NotificationListTile(
            title: "Congratulations on completing the Flutter Course!",
            icon: Icon(Icons.credit_card, color: Get.theme.colorScheme.primary),
            iconBackgroundColor: Get.theme.colorScheme.tertiary,
            notificationDate: DateTime.now(),
          ),
          NotificationListTile(
            title: "Congratulations on completing the Flutter Course!",
            icon: Icon(Icons.credit_card, color: Get.theme.colorScheme.primary),
            iconBackgroundColor: Get.theme.colorScheme.tertiary,
            notificationDate: DateTime.now().subtract(7.days),
          ),
        ],
      ),
    );
  }
}

class NotificationListTile extends StatelessWidget {
  const NotificationListTile({
    super.key,
    required this.title,
    required this.icon,
    required this.iconBackgroundColor,
    required this.notificationDate,
  });
  final String title;
  final Icon icon;
  final Color iconBackgroundColor;
  final DateTime notificationDate;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(12),
      color: Get.theme.colorScheme.surface,
      shadowColor: Get.theme.colorScheme.shadow.withValues(alpha: 0.18),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Get.theme.colorScheme.surface,
        leading: SizedBox(
          width: 44,
          height: 44,
          child: Container(
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: icon),
          ),
        ),
        title: Text(title, overflow: TextOverflow.ellipsis, maxLines: 1),
        subtitle: Row(
          spacing: 12,
          children: [
            Icon(Icons.access_time_filled),
            Text(_getTimeMethod(notificationDate)),
          ],
        ),
      ),
    );
  }

  String _getTimeMethod(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}w ago';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}
