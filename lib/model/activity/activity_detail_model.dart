import 'package:json2dart_safe/json2dart.dart';

import 'activity_user_model.dart';

class ActivityDetailModel {
  String? id;
  int? activityId;
  String? activityName;
  String? coverImg;
  String? activityDate;
  String? location;
  String? locationDetail;
  String? organizerId;
  String? organizerName;
  String? organizerProfilePicture;
  int? participantLimit;
  int? currentParticipants;
  int? status;
  String? description;
  List<String>? detailImages;
  List<String>? tags;
  List<ActivityUserModel>? participants;
  bool? isPaidEvent;
  double? price;
  String? url;
  String? createdAt;
  String? updatedAt;
  bool? isReview;
  bool? alreadyJoin;
  ActivityDetailModel(
      {this.id,
      this.activityId,
      this.activityName,
      this.coverImg,
      this.activityDate,
      this.location,
      this.locationDetail,
      this.organizerId,
      this.organizerName,
      this.organizerProfilePicture,
      this.participantLimit,
      this.currentParticipants,
      this.status,
      this.description,
      this.detailImages,
      this.tags,
      this.participants,
      this.isPaidEvent,
      this.price,
      this.url,
      this.createdAt,
      this.updatedAt,
      this.isReview,
      this.alreadyJoin});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('activityId', activityId)
      ..put('activityName', activityName)
      ..put('coverImg', coverImg)
      ..put('activityDate', activityDate)
      ..put('location', location)
      ..put('locationDetail', locationDetail)
      ..put('organizerId', organizerId)
      ..put('organizerName', organizerName)
      ..put('organizerProfilePicture', organizerProfilePicture)
      ..put('participantLimit', participantLimit)
      ..put('currentParticipants', currentParticipants)
      ..put('status', status)
      ..put('description', description)
      ..put('detailImages', detailImages)
      ..put('tags', tags)
      ..put('participants', participants?.map((v) => v.toJson()).toList())
      ..put('isPaidEvent', isPaidEvent)
      ..put('price', price)
      ..put('url', url)
      ..put('isReview', isReview)
      ..put('alreadyJoin', alreadyJoin)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  ActivityDetailModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    activityId = json.asInt('activityId');
    activityName = json.asString('activityName');
    coverImg = json.asString('coverImg');
    activityDate = json.asString('activityDate');
    location = json.asString('location');
    locationDetail = json.asString('locationDetail');
    organizerId = json.asString('organizerId');
    organizerName = json.asString('organizerName');
    organizerProfilePicture = json.asString('organizerProfilePicture');
    participantLimit = json.asInt('participantLimit');
    currentParticipants = json.asInt('currentParticipants');
    status = json.asInt('status');
    description = json.asString('description');
    detailImages = json.asList<String>('detailImages', null);
    tags = json.asList<String>('tags', null);
    participants = json.asList<ActivityUserModel>(
        'participants', (v) => ActivityUserModel.fromJson(v));
    isPaidEvent = json.asBool('isPaidEvent');
    isReview = json.asBool('isReview');
    alreadyJoin = json.asBool('alreadyJoin');
    price = json.asDouble('price');
    url = json.asString('url');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static ActivityDetailModel toBean(Map<String, dynamic> json) =>
      ActivityDetailModel.fromJson(json);
}
