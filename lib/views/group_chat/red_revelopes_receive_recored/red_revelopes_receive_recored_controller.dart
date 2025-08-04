import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:tik_tok_app/http/api/api.dart';
import 'package:tik_tok_app/model/chat/red_envelopes_record_model.dart';

class RedRevelopesReceiveRecoredController extends GetxController {
  final EasyRefreshController controller = EasyRefreshController();
  int page = 1;

  final records = <RedEnvelopesRecordModel>[].obs;

  fetchRecords(bool isRefresh) async {
    final resp = await Api.fetchRedEnvelopesRecord(page, 20);
    if (resp == null) {
      return;
    }
    page++;
    if (isRefresh) {
      records.value = resp;
    } else {
      records.addAll(resp);
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchRecords(true);
  }
}
