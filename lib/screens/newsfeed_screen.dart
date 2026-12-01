import 'package:material_ui/material_ui.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Hi +1 HBD SAKIN!',
      'numOfLikes': 100,
      'date': 'October 11',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': '— In a world full of algorithms 🌐',
      'numOfLikes': 200,
      'date': 'December 17',
      'hasImage': true,
      'imageUrl': 'assets/images/icon2.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Coffee, music, and a little peace. ☕',
      'numOfLikes': 85,
      'date': 'December 18',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Keep moving forward, one step at a time.',
      'numOfLikes': 156,
      'date': 'December 19',
      'hasImage': true,
      'imageUrl': 'assets/images/forward.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Another day, another opportunity to learn.',
      'numOfLikes': 64,
      'date': 'December 20',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Nothing beats a good road trip with friends. 🚗',
      'numOfLikes': 230,
      'date': 'December 21',
      'hasImage': true,
      'imageUrl': 'assets/images/roadtrip.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Small progress is still progress.',
      'numOfLikes': 92,
      'date': 'December 22',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Currently working on something new. 💻',
      'numOfLikes': 178,
      'date': 'December 23',
      'hasImage': true,
      'imageUrl': 'assets/images/coding.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Enjoying the little things in life.',
      'numOfLikes': 120,
      'date': 'December 24',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Stay curious. Stay creative. Stay consistent.',
      'numOfLikes': 310,
      'date': 'December 25',
      'hasImage': true,
      'imageUrl': 'assets/images/curious.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'Taking a break, enjoying the moment!',
      'numOfLikes': 145,
      'date': 'December 26',
      'hasImage': false,
      'avatarUrl': 'assets/images/icon.jpg',
    },
    {
      'userName': 'Earl Justine Baccay',
      'postContent': 'A little creativity goes a long way. 🎨',
      'numOfLikes': 275,
      'date': 'December 27',
      'hasImage': true,
      'imageUrl': 'assets/images/creativity.jpg',
      'avatarUrl': 'assets/images/icon.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return NewsFeedCard(
          userName: post['userName'],
          postContent: post['postContent'],
          numOfLikes: post['numOfLikes'],
          date: post['date'],
          hasImage: post['hasImage'],
          imageUrl: post['hasImage'] ? post['imageUrl'] : null,
          avatarUrl: post['avatarUrl'],
        );
      },
    );
  }
}
