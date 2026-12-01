import '../widgets/notification.dart' as notif;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {'name': 'Alex Santos', 'post': 'Post', 'description': 'Liked your post.'},
    {
      'name': 'Jamie Cruz',
      'post': 'Comment',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Taylor Reyes',
      'post': 'Post',
      'description': 'Shared a new post.',
    },
    {
      'name': 'Morgan Garcia',
      'post': 'Comment',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Chris Mendoza',
      'post': 'Post',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Jordan Flores',
      'post': 'Comment',
      'description': 'Replied to your comment.',
    },
    {
      'name': 'Sam Rivera',
      'post': 'Post',
      'description': 'Reacted to your post.',
    },
    {
      'name': 'Avery Dizon',
      'post': 'Comment',
      'description': 'Commented on your photo.',
    },
    {'name': 'Casey Ramos', 'post': 'Post', 'description': 'Liked your post.'},
    {
      'name': 'Riley Torres',
      'post': 'Comment',
      'description': 'Mentioned you in a post.',
    },
    {'name': 'Cameron Lim', 'post': 'Post', 'description': 'Shared your post.'},
    {
      'name': 'Skyler Aquino',
      'post': 'Comment',
      'description': 'Replied to your post.',
    },
    {
      'name': 'Drew Castillo',
      'post': 'Post',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Robin Bautista',
      'post': 'Comment',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Dakota Villanueva',
      'post': 'Post',
      'description': 'Reacted to your photo.',
    },
    {
      'name': 'Quinn Herrera',
      'post': 'Comment',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Emerson Valdez',
      'post': 'Post',
      'description': 'Liked your post.',
    },
    {
      'name': 'Parker Dominguez',
      'post': 'Comment',
      'description': 'Replied to your comment.',
    },
    {
      'name': 'Harper Tan',
      'post': 'Post',
      'description': 'Shared a new photo.',
    },
    {
      'name': 'Logan Perez',
      'post': 'Comment',
      'description': 'Commented on your post.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              notif.Notification(
                name: notifications[index]['name']!,
                post: notifications[index]['post']!,
                description: notifications[index]['description']!,
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
