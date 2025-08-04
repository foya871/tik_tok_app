import 'package:json2dart_safe/json2dart.dart';

class LineModel {
  List<ImgCdnList>? imgCdnList;
  List<VideoCdnList>? videoCdnList;

  LineModel({
    this.imgCdnList,
    this.videoCdnList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('imgCdnList', imgCdnList?.map((v) => v.toJson()).toList())
      ..put('videoCdnList', videoCdnList?.map((v) => v.toJson()).toList());
  }

  LineModel.fromJson(Map<String, dynamic> json) {
    imgCdnList = json.asList<ImgCdnList>(
        'imgCdnList', (v) => ImgCdnList.fromJson(Map<String, dynamic>.from(v)));
    videoCdnList = json.asList<VideoCdnList>('videoCdnList',
        (v) => VideoCdnList.fromJson(Map<String, dynamic>.from(v)));
  }

  static LineModel toBean(Map<String, dynamic> json) =>
      LineModel.fromJson(json);
}

class ImgCdnList {
  String? domain;
  String? id;
  String? url;

  ImgCdnList({
    this.domain,
    this.id,
    this.url,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('domain', domain)
      ..put('id', id)
      ..put('url', url);
  }

  ImgCdnList.fromJson(Map<String, dynamic> json) {
    domain = json.asString('domain');
    id = json.asString('id');
    url = json.asString('url');
  }
}

class VideoCdnList {
  String? domain;
  String? id;
  String? url;

  VideoCdnList({
    this.domain,
    this.id,
    this.url,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('domain', domain)
      ..put('id', id)
      ..put('url', url);
  }

  VideoCdnList.fromJson(Map<String, dynamic> json) {
    domain = json.asString('domain');
    id = json.asString('id');
    url = json.asString('url');
  }
}
