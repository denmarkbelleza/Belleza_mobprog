import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.fallbackAsset = 'assets/icons/images/denmark.jpg',
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;
  final String fallbackAsset;

  bool _isNetworkUrl(String value) {
    final lower = value.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildLeadingVisual() {
    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setSp(50),
        height: ScreenUtil().setSp(50),
        child: Center(child: icon),
      );
    }

    final path = imageUrl?.trim() ?? '';
    if (path.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        backgroundImage: AssetImage(fallbackAsset),
      );
    }

    if (_isNetworkUrl(path)) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        backgroundImage: NetworkImage(path),
        onBackgroundImageError: (_, _) {},
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(25),
      backgroundColor: Colors.grey[200],
      backgroundImage: AssetImage(path),
      onBackgroundImageError: (_, _) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildLeadingVisual(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomFont(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
