///视频列表查询参数
class QueryModel {
  int? createdType;
  int? playTimeType;
  String? tagTitles;

  QueryModel({
    this.createdType,
    this.playTimeType,
    this.tagTitles,
  });

  bool isCreatedTypeChanged(QueryModel other) =>
      (createdType ?? 0) != (other.createdType ?? 0);
  bool isPlayTimeTypeChanged(QueryModel other) =>
      (playTimeType ?? 0) != (other.playTimeType ?? 0);
  bool isTagTitlesChanged(QueryModel other) =>
      (tagTitles ?? '') != (other.tagTitles ?? '');

  // 最新
  bool isLatestCareChanged(QueryModel other) =>
      isCreatedTypeChanged(other) ||
      isPlayTimeTypeChanged(other) ||
      isTagTitlesChanged(other);

  // 最热
  bool isHottestCareChanged(QueryModel other) => isLatestCareChanged(other);

  bool isEqual(QueryModel other) =>
      !isCreatedTypeChanged(other) &&
      !isPlayTimeTypeChanged(other) &&
      !isTagTitlesChanged(other);
}
