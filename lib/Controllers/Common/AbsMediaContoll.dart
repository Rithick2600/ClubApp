import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';

abstract class MediaControll<T extends MediaFiles> {
  abstract List<T> mediaData;
  gotoViewPage(T data,List<T> listData);
  gotoMedia(List<T> listData);
}