// To parse this JSON data, do
//
//     final getAllBooksModel = getAllBooksModelFromJson(jsonString);



class GetAllBooksModel {
    BooksMasters? booksMasters;
    String? createdByName;

    int? stcode;
    String? msg;

    GetAllBooksModel({
        required this.booksMasters,
        required this.createdByName,
        this.msg,
        this.stcode
    });

  //     static Future<GetAllBooksModel> getValues(String meth)async{
  //   Responce res = Responce();
  //   res = await GetJWTTokenS.callApi();
  //   res = await ServiceGet.callApi(meth,res.responceBody!);
  //     return GetAllBooksModel.fromJson(jsonDecode(res.responceBody!),res);
  // }

    factory GetAllBooksModel.fromJson(Map<String, dynamic> json){
      // if(res.resCode! >= 200 && res.resCode! <=210){
        return
         GetAllBooksModel(
        booksMasters: BooksMasters.fromJson(json["booksMasters"]),
        createdByName: json["createdByName"],
      //  stcode: res.resCode,
        
    );
//       }else{
//  return   GetAllBooksModel(
//         booksMasters: null,
//         createdByName: null,
//     );
//       }
    }

    Map<String, dynamic> toJson() => {
        "booksMasters": booksMasters!.toJson(),
        "createdByName": createdByName,
    };
}

class BooksMasters {
    int id;
    int periodId;
    String title;
    String description;
    int bookTypeId;
    int createBy;
    String createdOn;
    int updateBy;
    String updateOn;
    String tags;
    List<dynamic> booksCommentsMaps;
    List<BooksMediaMap> booksMediaMaps;

    BooksMasters({
        required this.id,
        required this.periodId,
        required this.title,
        required this.description,
        required this.bookTypeId,
        required this.createBy,
        required this.createdOn,
        required this.updateBy,
        required this.updateOn,
        required this.tags,
        required this.booksCommentsMaps,
        required this.booksMediaMaps,
    });

    factory BooksMasters.fromJson(Map<String, dynamic> json) => BooksMasters(
        id: json["id"],
        periodId: json["periodId"],
        title: json["title"],
        description: json["description"],
        bookTypeId: json["bookTypeId"],
        createBy: json["createBy"],
        createdOn: json["createdOn"],
        updateBy: json["updateBy"],
        updateOn:json["updateOn"],
        tags: json["tags"],
        booksCommentsMaps: List<dynamic>.from(json["booksCommentsMaps"].map((x) => x)),
        booksMediaMaps: List<BooksMediaMap>.from(json["booksMediaMaps"].map((x) => BooksMediaMap.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "periodId": periodId,
        "title": title,
        "description": description,
        "bookTypeId": bookTypeId,
        "createBy": createBy,
        "createdOn": createdOn.toString(),
        "updateBy": updateBy,
        "updateOn": updateOn.toString(),
        "tags": tags,
        "booksCommentsMaps": List<dynamic>.from(booksCommentsMaps.map((x) => x)),
        "booksMediaMaps": List<dynamic>.from(booksMediaMaps.map((x) => x)),
    };
}

class BooksMediaMap {
    int id;
    int booksId;
    int mediaType;
    String mediaUrl;
    bool isActive;
    BooksMediaMap({
        required this.id,
        required this.booksId,
        required this.mediaType,
        required this.mediaUrl,
        required this.isActive,
    });

    factory BooksMediaMap.fromJson(Map<String, dynamic> json) {
      return BooksMediaMap(
        id: json["id"],
        booksId: json["booksId"],
        mediaType: json["mediaType"],
        mediaUrl: json["mediaUrl"],
        isActive: json["isActive"],
      
    );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "booksId": booksId,
        "mediaType": mediaType,
        "mediaUrl": mediaUrl,
        "isActive": isActive,
    };
}
