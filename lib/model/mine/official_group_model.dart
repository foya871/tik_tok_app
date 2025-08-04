class OfficialGroupModel {
  String? createdAt;
  int? groupType;
  String? id;
  String? link;
  String? name;
  int? sort;
  int? type;
  String? updatedAt;

  OfficialGroupModel(
      {this.createdAt,
      this.groupType,
      this.id,
      this.link,
      this.name,
      this.sort,
      this.type,
      this.updatedAt});

  OfficialGroupModel.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    groupType = json['groupType'];
    id = json['id'];
    link = json['link'];
    name = json['name'];
    sort = json['sort'];
    type = json['type'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['createdAt'] = createdAt;
    data['groupType'] = groupType;
    data['id'] = id;
    data['link'] = link;
    data['name'] = name;
    data['sort'] = sort;
    data['type'] = type;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
