import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.followerCount = 1000000,
    this.followingCount = 11,
  });

  final int followerCount;
  final int followingCount;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: AssetImage('assets/images/roadtrip.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage('assets/images/icon.jpg'),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.grey,
                          child: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(55)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Earl Justine Baccay',
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  Row(
                    children: [
                      CustomText(
                        text: _formatCount(widget.followerCount),
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: 'Followers',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      Icon(
                        Icons.circle,
                        size: ScreenUtil().setSp(5),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: _formatCount(widget.followingCount),
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: 'Following',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomButton(buttonName: 'Follow', onPressed: () {}),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonName: 'Message',
                        onPressed: () {},
                        buttonType: 'outlined',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              indicatorColor: FB_DARK_PRIMARY,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            Expanded(
              child: TabBarView(children: [_posts(), _about(), _photos()]),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${_formatCompactNumber(count / 1000000)}M';
    }
    if (count >= 1000) {
      return '${_formatCompactNumber(count / 1000)}K';
    }
    return count.toString();
  }

  String _formatCompactNumber(double value) {
    final formatted = value.toStringAsFixed(value >= 100 ? 0 : 1);
    return formatted.endsWith('.0')
        ? formatted.substring(0, formatted.length - 2)
        : formatted;
  }

  // POSTS TAB
  Widget _posts() {
    return ListView(
      children: [
        PostCard(
          userName: 'Earl Justine Baccay',
          postContent: 'Wya shawties?',
          numOfLikes: 100,
          date: 'October 11',
          avatarUrl: 'assets/images/icon.jpg',
        ),
        PostCard(
          userName: 'Earl Justine Baccay',
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imageUrl: 'assets/images/icon2.jpg',
          avatarUrl: 'assets/images/icon.jpg',
        ),
        PostCard(
          userName: 'Earl Justine Baccay',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imageUrl: 'assets/images/creativity.jpg',
          avatarUrl: 'assets/images/icon.jpg',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _about() {
    return ListView(
      children: [
        CustomInformation(
          name: 'Work',
          post: 'Krusty Crab',
          description: 'Making the best burgers in town.',
        ),
        CustomInformation(
          name: 'Education',
          post: 'National University',
          description: 'BSIT',
        ),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila',
          description: 'Philippines',
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        Image.asset('assets/images/icon.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/icon2.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/roadtrip.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/creativity.jpg', fit: BoxFit.cover),
      ],
    );
  }
}
