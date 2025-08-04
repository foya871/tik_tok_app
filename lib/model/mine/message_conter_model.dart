class MessageConterModel {
  int? consumerUserId;
  String? content;
  String? createdAt;
  int? gold;
  int? informationType;
  String? msgActionDesc;
  int? producerIdentity;
  String? producerLogo;
  String? producerName;
  int? producerUserId;
  QuoteMsg? quoteMsg;
  int? ticketType;
  bool? attentionHe;
  String? updatedAt;

  MessageConterModel(
      {this.consumerUserId,
      this.content,
      this.createdAt,
      this.gold,
      this.informationType,
      this.msgActionDesc,
      this.producerIdentity,
      this.producerLogo,
      this.producerName,
      this.producerUserId,
      this.quoteMsg,
      this.ticketType,
      this.updatedAt});

  MessageConterModel.fromJson(Map<String, dynamic> json) {
    consumerUserId = json['consumerUserId'];
    content = json['content'];
    createdAt = json['createdAt'];
    gold = json['gold'];
    informationType = json['informationType'];
    msgActionDesc = json['msgActionDesc'];
    producerIdentity = json['producerIdentity'];
    producerLogo = json['producerLogo'];
    producerName = json['producerName'];
    producerUserId = json['producerUserId'];
    quoteMsg =
        json['quoteMsg'] != null ? QuoteMsg.fromJson(json['quoteMsg']) : null;
    ticketType = json['ticketType'];
    attentionHe = json['attentionHe'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['consumerUserId'] = consumerUserId;
    data['content'] = content;
    data['createdAt'] = createdAt;
    data['gold'] = gold;
    data['informationType'] = informationType;
    data['msgActionDesc'] = msgActionDesc;
    data['producerIdentity'] = producerIdentity;
    data['producerLogo'] = producerLogo;
    data['producerName'] = producerName;
    data['producerUserId'] = producerUserId;
    if (quoteMsg != null) {
      data['quoteMsg'] = quoteMsg?.toJson();
    }
    data['ticketType'] = ticketType;
    data['attentionHe'] = attentionHe;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class QuoteMsg {
  String? quoteSubContent;
  int? quoteSubId;
  String? quoteSubImg;
  int? quoteSubImgType;
  int? quoteSubLinkType;
  int? quoteSubType;

  QuoteMsg(
      {this.quoteSubContent,
      this.quoteSubId,
      this.quoteSubImg,
      this.quoteSubImgType,
      this.quoteSubLinkType,
      this.quoteSubType});

  QuoteMsg.fromJson(Map<String, dynamic> json) {
    quoteSubContent = json['quoteSubContent'];
    quoteSubId = json['quoteSubId'];
    quoteSubImg = json['quoteSubImg'];
    quoteSubImgType = json['quoteSubImgType'];
    quoteSubLinkType = json['quoteSubLinkType'];
    quoteSubType = json['quoteSubType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['quoteSubContent'] = quoteSubContent;
    data['quoteSubId'] = quoteSubId;
    data['quoteSubImg'] = quoteSubImg;
    data['quoteSubImgType'] = quoteSubImgType;
    data['quoteSubLinkType'] = quoteSubLinkType;
    data['quoteSubType'] = quoteSubType;
    return data;
  }
}
