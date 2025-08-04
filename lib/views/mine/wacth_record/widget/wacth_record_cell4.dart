import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';

///我的界面 笔记cell(浏览记录，购买记录)
class WacthRecordCell4 extends StatefulWidget {
  final PictureCellModel item;

  const WacthRecordCell4({super.key, required this.item});

  @override
  State<WacthRecordCell4> createState() => _WacthRecordCell4State();
}

class _WacthRecordCell4State extends State<WacthRecordCell4> {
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
                      Container(),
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
