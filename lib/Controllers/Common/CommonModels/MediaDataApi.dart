
import 'package:clubapp/Controllers/Common/CommonModels/MediaFiles.dart';
import 'package:clubapp/Models/ServiceModels/ResPonceModel.dart';
import 'package:clubapp/Service/ServicePost.dart';

class MediaDataApi extends MediaFiles{
  // int? id;
  int? MediaID;
  // int? mediaType;
  // String? mediaURl;
  int? stCode;
  String? resmsg;
  bool? isactive;


  MediaDataApi ({
    required this.MediaID,
    required super.mediaType,
    required super.mediaUrl,
    required this.stCode,
    required this.isactive,
    required this.resmsg
  });

  static Future<Responce> getValues(String meth,String token,MediaDataApi postmembers)async{
    Responce res = new Responce();
      var body;
    if(meth.contains('PostProjectMediamap')){
      body = postmembers.toProjectJson();
    }
    if(meth.contains("PostBookPdf")){
    body =  postmembers.tobookJson();
    }
    if(meth.contains("PostRuleMediaMap"))
    {
      body = postmembers.toRulesJson();
    }
    res = await ServicePost.callApi(meth,token ,body);
   
   return res;
  }

      Map<String, dynamic> tobookJson() => {
        "id": 0,
        "booksId": MediaID,
        "mediaType":mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isactive,
    };

        Map<String, dynamic> toProjectJson() => {
      "id":0,
        "projectId": MediaID,
        "mediaType":mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isactive,
    };

       Map<String, dynamic> toRulesJson() => {
      "id":0,
        "rulesId": MediaID,
        "mediaType":mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isactive,
    };
}