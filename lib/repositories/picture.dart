import 'package:tik_tok_app/http/service/api_service.dart';
import 'package:tik_tok_app/model/picture_cell_model/picture_cell_model.dart';
import 'package:tik_tok_app/model/picture_detail_model/picture_detail_model.dart';

abstract class PictureRepository {
  Future<List<PictureCellModel>> fetchPictureList(
      {int? sortType, String? title, int? page = 1, int? pageSize});

  Future<PictureDetailModel> fetchPictureDetailById(int portrayPicId);

  Future<void> pay(int portrayPicId);
}

class PictureRepositoryImpl implements PictureRepository {
  @override
  Future<List<PictureCellModel>> fetchPictureList(
      {int? sortType, String? title, int? page = 1, int? pageSize = 20}) async {
    List<PictureCellModel> result = await httpInstance.get(
        url: 'portray/getPictureList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'title': title,
        },
        complete: PictureCellModel.fromJson);

    return result;
  }

  @override
  Future<PictureDetailModel> fetchPictureDetailById(int portrayPicId) async {
    PictureDetailModel result = await httpInstance.get(
        url: 'portray/getPictureDetailById',
        queryMap: {
          'portrayPicId': portrayPicId,
        },
        complete: PictureDetailModel.fromJson);

    return result;
  }

  @override
  Future<void> pay(int portrayPicId) async {
    await httpInstance.post(url: 'portray/pur', body: {
      'portrayPicId': portrayPicId,
    });
  }
}
