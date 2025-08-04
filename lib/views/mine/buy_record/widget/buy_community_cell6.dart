import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/model/community/community_model.dart';

///我的界面 笔记cell(浏览记录，购买记录)
class BuyCommunityCell6 extends StatefulWidget {
  final CommunityModel model;

  const BuyCommunityCell6({super.key, required this.model});

  @override
  State<BuyCommunityCell6> createState() => _BuyCommunityCell6State();
}

class _BuyCommunityCell6State extends State<BuyCommunityCell6> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    children: [
                      const Spacer(),
                      SizedBox(
                        width: 3.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onTapLike() async {
    setState(() {});
  }
}
