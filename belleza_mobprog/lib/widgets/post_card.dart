import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_font.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? avatarImagePath;
  final String? postImagePath;
  final String fallbackAsset;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.avatarImagePath,
    this.postImagePath,
    this.fallbackAsset = 'assets/icons/images/denmark.jpg',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _currentLikes;

  @override
  void initState() {
    super.initState();
    _currentLikes = widget.numOfLikes;
  }

  bool _isNetworkUrl(String value) {
    final lower = value.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  ImageProvider? _resolveAvatarProvider() {
    final path = widget.avatarImagePath?.trim() ?? '';
    if (path.isEmpty) {
      return AssetImage(widget.fallbackAsset);
    }
    if (_isNetworkUrl(path)) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  String _resolveDetailImageUrl() {
    if (!widget.hasImage) return '';
    final path = widget.postImagePath?.trim() ?? '';
    return path.isNotEmpty ? path : widget.fallbackAsset;
  }

  String _resolveDetailProfileImageUrl() {
    final path = widget.avatarImagePath?.trim() ?? '';
    return path.isNotEmpty ? path : widget.fallbackAsset;
  }

  Widget _buildPostImage() {
    final path = widget.postImagePath?.trim() ?? '';
    if (path.isEmpty) {
      return Image.asset(
        widget.fallbackAsset,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => SizedBox(
          width: double.infinity,
          height: ScreenUtil().setHeight(200),
          child: const Placeholder(),
        ),
      );
    }

    if (_isNetworkUrl(path)) {
      return Image.network(
        path,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Image.asset(
          widget.fallbackAsset,
          width: double.infinity,
          height: ScreenUtil().setHeight(200),
          fit: BoxFit.cover,
        ),
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Image.asset(
        widget.fallbackAsset,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolveAvatarProvider();

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: widget.userName,
              postContent: widget.postContent,
              date: widget.date,
              numOfLikes: _currentLikes,
              imageUrl: _resolveDetailImageUrl(),
              profileImageUrl: _resolveDetailProfileImageUrl(),
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(18),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: avatarProvider,
                    onBackgroundImageError: avatarProvider != null
                        ? (_, _) {}
                        : null,
                    child: avatarProvider == null
                        ? Icon(
                            Icons.person,
                            size: ScreenUtil().setSp(18),
                            color: Colors.black54,
                          )
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              if (widget.hasImage) _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentLikes++;
                      });
                    },
                    icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: '$_currentLikes',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      debugPrint('Comment');
                    },
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      debugPrint('Share');
                    },
                    icon: const Icon(Icons.share, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.person, size: ScreenUtil().setSp(20)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomFont(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
