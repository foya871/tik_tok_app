import '../../generate/app_image_path.dart';

class UserUtils {
  static String queryUserUpLeveImg(int medal) {
    switch (medal) {
      case 1:
        return AppImagePath.mine_vip_leave_1;
      case 2:
        return AppImagePath.mine_vip_leave_2;
      case 3:
        return AppImagePath.mine_vip_leave_3;
      case 4:
        return AppImagePath.mine_vip_leave_4;
      case 5:
        return AppImagePath.mine_vip_leave_5;
      case 6:
        return AppImagePath.mine_vip_leave_6;
      case 7:
        return AppImagePath.mine_vip_leave_7;
      case 8:
        return AppImagePath.mine_vip_leave_8;
      case 9:
        return AppImagePath.mine_vip_leave_9;
      case 10:
        return AppImagePath.mine_vip_leave_10;
      default:
        return '';
    }
  }
}
