import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final notifications = List.generate(
      20,
      (index) => {
        'name': 'User ${index + 1}',
        'post': 'Post #${index + 1}',
        'description': 'Notification details for item ${index + 1}',
        'imageUrl': index % 3 == 0
            ? 'assets/icons/images/denmark.jpg'
            : index % 3 == 1
            ? 'https://picsum.photos/id/1062/200/200'
            : '',
      },
    );

    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'],
          );
        },
      ),
    );
  }
}
