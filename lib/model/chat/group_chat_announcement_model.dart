import 'dart:convert';

class GroupChatAnnouncementModel {
  final String? content;
  final String? createdAt;
  final String? id;
  final bool? status;
  final String? updatedAt;

  GroupChatAnnouncementModel({
    this.content,
    this.createdAt,
    this.id,
    this.status,
    this.updatedAt,
  });

  GroupChatAnnouncementModel copyWith({
    String? content,
    String? createdAt,
    String? id,
    bool? status,
    String? updatedAt,
  }) {
    return GroupChatAnnouncementModel(
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'content': content,
      'createdAt': createdAt,
      'id': id,
      'status': status,
      'updatedAt': updatedAt,
    };
  }

  factory GroupChatAnnouncementModel.fromMap(Map<String, dynamic> map) {
    return GroupChatAnnouncementModel(
      content: map['content'] as String?,
      createdAt: map['createdAt'] as String?,
      id: map['id'] as String?,
      status: map['status'] as bool?,
      updatedAt: map['updatedAt'] as String?,
    );
  }

  String toJson() => json.encode(toMap());

  factory GroupChatAnnouncementModel.fromJson(String source) =>
      GroupChatAnnouncementModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'GroupChatAnnouncementModel(content: $content, createdAt: $createdAt, id: $id, status: $status, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant GroupChatAnnouncementModel other) {
    if (identical(this, other)) return true;

    return other.content == content &&
        other.createdAt == createdAt &&
        other.id == id &&
        other.status == status &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return content.hashCode ^
        createdAt.hashCode ^
        id.hashCode ^
        status.hashCode ^
        updatedAt.hashCode;
  }
}
