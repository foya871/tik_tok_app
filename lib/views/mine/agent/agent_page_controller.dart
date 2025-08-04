import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/mine/agent_data_model.dart';
import 'package:get/get.dart';

class AgentPageController extends GetxController {
  Rx<AgentDataModel> agentData = AgentDataModel().obs;

  @override
  void onReady() {
    super.onReady();
    getHttpData();
  }

  getHttpData() {
    Api.getAgentData().then((value) {
      if (value != null) {
        agentData.value = value;
      }
    });
  }
}
