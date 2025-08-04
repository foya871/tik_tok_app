import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tik_tok_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:tik_tok_app/utils/color.dart';

class ContactInputDialog extends BaseConfirmDialog<String> {
  final TextEditingController controller;

  ContactInputDialog(
    this.controller, {
    void Function(String)? onConfirmInput,
  }) : super(
            titleText: '联系方式',
            descWidget: Container(
                decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(5.w)),
                child: TextField(
                  controller: controller,
                  style: TextStyle(fontSize: 14.w, color: COLOR.black),
                  decoration: InputDecoration(
                    fillColor: Colors.white.withValues(alpha: 0.1),
                    border: InputBorder.none,
                    hintText: '输入您的联系方式，稍后给您联系',
                    hintStyle:
                        TextStyle(color: COLOR.color_999999, fontSize: 12.w),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
                  ),
                )),
            cancelText: '取消',
            confirmText: '确定',
            onConfirm: () {
              onConfirmInput?.call(controller.text);
            },
            onCancel: () {
              onConfirmInput?.call("");
            });

  static Future<String> showDialog() async {
    final completer = Completer<String>(); // 使用 Completer 处理异步结果

    final TextEditingController controller = TextEditingController();

    final dialog = ContactInputDialog(
      controller,
      onConfirmInput: (input) {
        completer.complete(input);
      },
    );

    await dialog.show();
    return completer.future;
  }
}
