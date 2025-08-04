import 'package:json2dart_safe/json2dart.dart';
import 'package:tik_tok_app/model/community/community_video_model.dart';

class CommunityInfoModel {
  int? dataType; //0-普通 1-图片 2-视频
  int? type; //0-普通 1-图片 2-视频
  String? text;
  String? image;
  List<String>? images;
  CommunityVideoModel? video;

  CommunityInfoModel.addText(int this.dataType, String this.text);

  CommunityInfoModel.addImage(int this.dataType, String this.image);

  CommunityInfoModel.addVideo(
      int this.dataType, CommunityVideoModel this.video);

  CommunityInfoModel.addText2(
      int this.dataType, int this.type, String this.text);

  CommunityInfoModel.addImage2(int this.dataType, int this.type, this.images);

  CommunityInfoModel.addVideo2(
      int this.dataType, int this.type, CommunityVideoModel this.video);

  CommunityInfoModel({
    this.dataType,
    this.type,
    this.text,
    this.image,
    this.images,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dataType', dataType)
      ..put('type', type)
      ..put('text', text)
      ..put('image', image)
      ..put('images', images)
      ..put('video', video);
  }

  CommunityInfoModel.fromJson(Map<String, dynamic> json) {
    dataType = json.asInt('dataType');
    type = json.asInt('type');
    text = json.asString('text');
    image = json.asString('image');
    images = json.asList<String>('images');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityInfoModel toBean(dynamic json) =>
      CommunityInfoModel.fromJson(json);
}
