import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/diolog/dialog.dart';
import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../http/api/api.dart';
import '../../../utils/file_downloader.dart';

List<FAQItem> faqItems = [
  FAQItem(
    question: '为什么充值不了?',
    answer: '由于网络原因，请尝试切换网络或者更换支付方式。如果大额无法支付可以通过小额购买金币，金币兑换VIP。如还未解决，请联系在线客服',
  ),
  FAQItem(
    question: '充值后没到账？',
    answer: '充值到账会有延迟，正常情况到账时间为1小时内，若超过12小时未到账可联系客服为您加紧处理!(在您反馈时需要上传支付成功的截图哦',
  ),
  FAQItem(
    question: '如何分享给好友？',
    answer:
        '点击【我的】一【分享】即可进入分享界面。在分享页面点击【保存图片分享】即可保存图片到相册，要分享时选择相册到图片即可;点击【复制分享链接】即可复制文字分享，分享时长按粘贴即可',
  ),
  FAQItem(
    question: '分享给好友后，没有送VIP',
    answer: '邀请好友注册后，需查看好友推广码是否有填写为你的分享码，若没有则需手动填写',
  ),
  FAQItem(
    question: '购买会员/金币支付失败',
    answer: '使用支付宝支付失败时，请间隔2分钟重试，如果还是不行，可以换种支付方式或者给客服留言',
  ),
  FAQItem(
    question: '如何填写邀请码？',
    answer: '在【我的】页面点击个人头像或者设置即可跳转页面，然后点击【输入推广码】打开新页面，输入对方的推广码即可(ps:邀请码要注意大小写)',
  ),
  FAQItem(
    question: '忘记密码，如何找回账号',
    answer: '请保存好个人推广码或注册账号，向客服留言反馈为你重置修改',
  ),
];

class FeedbackLogic extends GetxController {
  FeedbackLogic get to => Get.find<FeedbackLogic>();

  TextEditingController inputFeedback = TextEditingController();

  ///封面本地地址
  List<String> localPicList = [];

  late int videoId;

  void showQuestion() {}

  @override
  void onInit() {
    super.onInit();
    videoId = int.tryParse(Get.parameters['videoId'] ?? '') ?? 0;
  }

  @override
  onClose() {
    super.onClose();
    inputFeedback.dispose();
  }

  Future<void> onSubmit(BuildContext context) async {
    if (inputFeedback.text.isEmpty) {
      showToast("请填写问题描述");
      return;
    }
    final result = await FutureLoadingDialog.progress(
      (_) => Api.commitFeedback(
        videoId,
        feedbackDesc: inputFeedback.text,
        images: localPicList,
      ),
      tips: '正在提交...',
    ).show();
    if (result == null || result == FileDownloaderResult.fail) {
      EasyToast.show('提交失败');
      return;
    } else {
      EasyToast.show('提交成功');
      Get.back();
    }
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({
    required this.question,
    required this.answer,
  });
}
