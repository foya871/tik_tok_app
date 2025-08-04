import 'package:json2dart_safe/json2dart.dart';

class LivesModel {
  String? createdAt;
  List<Girls>? girls;
  bool? isLiveStreamVip;
  int? type;
  String? updatedAt;

  LivesModel({
    this.createdAt,
    this.girls,
    this.isLiveStreamVip,
    this.type,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('girls', girls?.map((v) => v.toJson()).toList())
      ..put('isLiveStreamVip', isLiveStreamVip)
      ..put('type', type)
      ..put('updatedAt', updatedAt);
  }

  LivesModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    girls = json.asList<Girls>(
        'girls', (v) => Girls.fromJson(Map<String, dynamic>.from(v)));
    isLiveStreamVip = json.asBool('isLiveStreamVip');
    type = json.asInt('type');
    updatedAt = json.asString('updatedAt');
  }

  static LivesModel toBean(Map<String, dynamic> json) =>
      LivesModel.fromJson(json);
}

class Girls {
  String? avatarUrl;
  String? hlsPlaylist;
  String? previewUrlThumbSmall;
  String? status;
  String? username;
  int? viewersCount;

  Girls({
    this.avatarUrl,
    this.hlsPlaylist,
    this.previewUrlThumbSmall,
    this.status,
    this.username,
    this.viewersCount,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('avatarUrl', avatarUrl)
      ..put('hlsPlaylist', hlsPlaylist)
      ..put('previewUrlThumbSmall', previewUrlThumbSmall)
      ..put('status', status)
      ..put('username', username)
      ..put('viewersCount', viewersCount);
  }

  Girls.fromJson(Map<String, dynamic> json) {
    avatarUrl = json.asString('avatarUrl');
    hlsPlaylist = json.asString('hlsPlaylist');
    previewUrlThumbSmall = json.asString('previewUrlThumbSmall');
    status = json.asString('status');
    username = json.asString('username');
    viewersCount = json.asInt('viewersCount');
  }
}
