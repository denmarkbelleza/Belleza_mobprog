import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _profileName = 'Denmark Jay D. Belleza';
  static const String _followersCount = '2.5K';
  static const String _followingCount = '20';
  static const String _coverUrl =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeV-vaMJF0jxYkEOcoLtJsBZysG2ZTxtvmV1O06JI-oLR4276YaxcRcVY&s=10';
  static const String _avatarAsset = 'assets/icons/images/denmark.jpg';

  bool _isNetworkImage(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildPhotoTile(String path) {
    final trimmed = path.trim();
    Widget imageWidget;

    if (trimmed.isEmpty) {
      imageWidget = Image.asset(_avatarAsset, fit: BoxFit.cover);
    } else if (_isNetworkImage(trimmed)) {
      imageWidget = Image.network(
        trimmed,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Image.asset(_avatarAsset, fit: BoxFit.cover),
      );
    } else {
      imageWidget = Image.asset(
        trimmed,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Image.asset(_avatarAsset, fit: BoxFit.cover),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: imageWidget,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(200),
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(_coverUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -ScreenUtil().setHeight(50),
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(50),
                          backgroundColor: Colors.grey[300],
                          backgroundImage: const AssetImage(_avatarAsset),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: ScreenUtil().setSp(15),
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: ScreenUtil().setSp(16),
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(58)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: _profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(6)),
                    Row(
                      children: [
                        CustomFont(
                          text: _followersCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomFont(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(8)),
                        CustomFont(
                          text: _followingCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        CustomFont(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(12)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          fontColor: FB_DARK_PRIMARY,
                          onPressed: () {
                            debugPrint('Followed $_profileName');
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          fontColor: Colors.black,
                          outlineColor: FB_DARK_PRIMARY,
                          onPressed: () {
                            debugPrint('Message $_profileName');
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(1050),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: const [
        PostCard(
          userName: _profileName,
          postContent:
              'Hitting the court and testing our profile tab in Lab 3A!',
          numOfLikes: 145,
          date: 'December 4',
          hasImage: true,
          avatarImagePath: _avatarAsset,
          postImagePath: 'assets/icons/images/Tennis.jpg',
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Testing empty fallback image on a profile post.',
          numOfLikes: 68,
          date: 'December 2',
          hasImage: true,
          avatarImagePath: '',
          postImagePath: '',
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Quick update before heading out.',
          numOfLikes: 42,
          date: 'November 29',
          hasImage: false,
          avatarImagePath: _avatarAsset,
        ),
      ],
    );
  }

  Widget _about() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
      child: Column(
        children: [
          const CustomInformation(
            name: 'School',
            post: 'National University (INF241)',
            description: 'Student ID: 2024-1005391',
            imageUrl: 'assets/icons/images/Deu.jpg',
          ),
          const CustomInformation(
            name: 'Hobbies',
            post: 'Playing Tennis',
            description: 'Court sessions, staying active, and hanging out',
            imageUrl: 'assets/icons/images/Tennis.jpg',
          ),
          CustomInformation(
            name: 'Profile Info',
            post: 'Manila, Philippines',
            description: 'Building Flutter apps and learning layouts',
            icon: Icon(
              Icons.sports_tennis,
              color: FB_PRIMARY,
              size: ScreenUtil().setSp(30),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    final photos = [
      'assets/icons/images/Tennis.jpg',
      'assets/icons/images/denmark.jpg',
      'assets/icons/images/flight.jpg',
      'assets/icons/images/locked.jpg',
      'https://picsum.photos/id/237/400/400',
      '',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
      crossAxisSpacing: ScreenUtil().setWidth(10),
      mainAxisSpacing: ScreenUtil().setHeight(10),
      crossAxisCount: 2,
      children: photos.map(_buildPhotoTile).toList(),
    );
  }
}
