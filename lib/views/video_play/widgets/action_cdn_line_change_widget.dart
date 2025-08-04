import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';

class ActionCdnLineChangeWidget extends StatefulWidget {
  const ActionCdnLineChangeWidget({
    super.key,
    required this.controllerTag,
    required this.videoId,
    required this.onShowChangeLineDialog,
  });
  final String controllerTag;
  final int videoId;
  final void Function() onShowChangeLineDialog;

  @override
  State<ActionCdnLineChangeWidget> createState() =>
      _ActionCdnLineChangeWidgetState();
}

class _ActionCdnLineChangeWidgetState extends State<ActionCdnLineChangeWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onShowChangeLineDialog,
      child:
          Image.asset(AppImagePath.icons_ic_play_cdn_line_change, width: 74.w),
    );
  }
}
