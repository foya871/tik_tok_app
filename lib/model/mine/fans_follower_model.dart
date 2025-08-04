class FansFollowerModel {
  bool? blogger;
  int? bu;
  int? dynNum;
  bool? attention;
  bool? attentionHe;
  String? logo;
  String? nickName;
  String? personSign;
  int? userId;
  int? vipType;
  int? workNum;
  int? totalNum;

  FansFollowerModel(
      {this.blogger,
      this.bu,
      this.dynNum,
      this.attention = false,
      this.attentionHe = false,
      this.logo,
      this.nickName,
      this.personSign,
      this.userId,
      this.vipType,
      this.totalNum,
      this.workNum});

  FansFollowerModel.fromJson(Map<String, dynamic> json) {
    blogger = json['blogger'];
    bu = json['bu'];
    dynNum = json['dynNum'];
    attention = json['attention'];
    attentionHe = json['attentionHe'];
    logo = json['logo'];
    nickName = json['nickName'];
    personSign = json['personSign'];
    userId = json['userId'];
    vipType = json['vipType'];
    workNum = json['workNum'];
    totalNum = json['totalNum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['blogger'] = blogger;
    data['bu'] = bu;
    data['dynNum'] = dynNum;
    data['attention'] = attention;
    data['attentionHe'] = attentionHe;
    data['logo'] = logo;
    data['nickName'] = nickName;
    data['personSign'] = personSign;
    data['userId'] = userId;
    data['vipType'] = vipType;
    data['workNum'] = workNum;
    data['totalNum'] = totalNum;
    return data;
  }
}
