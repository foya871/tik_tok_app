import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/utils/utils.dart';

class CreateTimeWidget extends StatelessWidget {
  final String createdAt;

  const CreateTimeWidget({super.key, required this.createdAt});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment.centerLeft,
      child: Text(
        "${Utils.dateFmt(createdAt)}发布",
        style: TextStyle(color: const Color(0xff999999), fontSize: 12.sp),
      ),
    );
  }
}
