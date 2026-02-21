import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessagesView extends StatelessWidget {
  const MessagesView({super.key});

  static final List<_MessageItem> _messages = [
    _MessageItem(
      title: 'Bert Pullman',
      isOnline: true,
      description:
          'Congratulations on completing the first lesson, keep up the good work!',
      sendAt: DateTime(2026, 2, 19, 16, 25),
      previewColor: const Color(0xffffe7ee),
    ),
    _MessageItem(
      title: 'Olivia Green',
      isOnline: false,
      description: 'Your assignment has been reviewed. Please check feedback.',
      sendAt: DateTime(2026, 2, 19, 13, 10),
      previewColor: const Color(0xffe7f0ff),
    ),
    _MessageItem(
      title: 'Course Support',
      isOnline: true,
      description: 'New resources were added for the UI Design module.',
      sendAt: DateTime(2026, 2, 18, 10, 42),
      previewColor: const Color(0xffeef9e9),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: _messages.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final message = _messages[index];
        return MessageView(
          title: message.title,
          isOnline: message.isOnline,
          description: message.description,
          sendAt: message.sendAt,
          child: index != 1
              ? Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: message.previewColor,
                  ),
                  child: const Center(child: Icon(Icons.thumb_up, size: 48)),
                )
              : null,
        );
      },
    );
  }
}

class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.title,
    required this.isOnline,
    required this.description,
    required this.sendAt,
    this.child,
  });
  final String title;
  final bool isOnline;
  final String description;
  final DateTime sendAt;
  final Widget? child;

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final suffix = dateTime.hour >= 12 ? 'pm' : 'am';
    return '$hour:$minute$suffix';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 12,
          children: [
            Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Color(0xffd8ffef),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset("assets/illustrations/11.png"),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          isOnline ? 'online' : 'offline',
                          style: TextStyle(
                            fontSize: 12,
                            color: isOnline
                                ? Get.theme.colorScheme.primary
                                : Get.theme.colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  _formatTime(sendAt),
                  style: TextStyle(
                    fontSize: 12,
                    color: Get.theme.colorScheme.secondary,
                  ),
                ),
              ],
            ),
            Text(
              description,
              style: TextStyle(color: Get.theme.colorScheme.secondary),
            ),
            ?child,
          ],
        ),
      ),
    );
  }
}

class _MessageItem {
  const _MessageItem({
    required this.title,
    required this.isOnline,
    required this.description,
    required this.sendAt,
    required this.previewColor,
  });

  final String title;
  final bool isOnline;
  final String description;
  final DateTime sendAt;
  final Color previewColor;
}
