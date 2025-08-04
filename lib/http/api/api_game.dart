part of 'api.dart';

extension ApiGame on _Api {
  Future<List<GameListModel>> fetchGameList(
      int type, int page, int pageSize) async {
    try {
      final resp = await httpInstance.get(
          url: "adultgame/getGameList",
          queryMap: {"type": type, "page": page, "pageSize": pageSize},
          complete: GameListModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<GameListModel>> fetchPurchasedGameList(
      int page, int pageSize) async {
    try {
      final resp = await httpInstance.get(
          url: "adultgame/getBuyGameRecord",
          queryMap: {"page": page, "pageSize": pageSize},
          complete: GameListModel.fromMap);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<GameListModel?> buyGame(int gameId) async {
    try {
      final resp = await httpInstance.post(
          url: "adultgame/buyGame",
          body: {"gameId": gameId},
          complete: GameListModel.fromMap);
      return resp;
    } catch (e) {
      return null;
    }
  }
}
