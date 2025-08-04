import 'package:tik_tok_app/assets/app_color.dart';
import 'package:tik_tok_app/components/image_view.dart';
import 'package:tik_tok_app/components/text_view.dart';
import 'package:tik_tok_app/generate/app_image_path.dart';
import 'package:tik_tok_app/utils/color.dart';
import 'package:tik_tok_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AgentRulePage extends StatefulWidget {
  const AgentRulePage({super.key});

  @override
  State<AgentRulePage> createState() => _AgentRulePageState();
}

class _AgentRulePageState extends State<AgentRulePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('代理规则'), backgroundColor: COLOR.color_161616),
      backgroundColor: COLOR.color_161616,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            TextView(
              text: "如何推广",
              fontSize: 16.w,
              color: AppColor.white,
              fontWeight: FontWeight.w500,
            ),
            10.verticalSpace,
            const ImageView(
              src: AppImagePath.mine_agent_rule_1,
              width: double.infinity,
            ),
            20.verticalSpace,
            TextView(
              text: "业绩返佣",
              fontSize: 16.w,
              color: AppColor.white,
              fontWeight: FontWeight.w500,
            ),
            10.verticalSpace,
            const ImageView(
              src: AppImagePath.mine_agent_rule_2,
              width: double.infinity,
            ),
            25.verticalSpace,
          ],
        ).paddingHorizontal(14.w),
      ),
    );
  }
}
