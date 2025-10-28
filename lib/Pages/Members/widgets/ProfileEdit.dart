
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Constant/UserDetails.dart';
import 'package:clubapp/Controllers/Members.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileEdit extends StatefulWidget {
  final String? initialImage;
  final int memberID;
   ProfileEdit({required this.memberID,required this.initialImage,Key? key})
      : super(key: key);

  @override
  State<ProfileEdit> createState() => _PhotoBrowserPageState();
}

class _PhotoBrowserPageState extends State<ProfileEdit> {
  String ?image ;

  @override
  void initState() {
    image = widget.initialImage;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return 
      SafeArea(
        child: Container(
          color: Colors.black,
          child: Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  maxScale: 4.0,
                  child: Image.network(
                    image!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Container(
                width: ScreenSpace.width(context),
                height: ScreenSpace.bodyheight(context)*0.1,
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: _closeButton(context),
              ),

              Visibility(
                visible:  context.watch<MembersCon>().apicalledPic,
                child: Center(child: CircularProgressIndicator()),)
             // ,
            ],
          ),
           // ),
          ),
      );
  }

  Row _closeButton(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.end,
        children: [
        UserDetails.memberId != widget.memberID?
        SizedBox()
        :
          GestureDetector(
            onTap: () {
             openMediafiles(context);
            },
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(.4),
              ),
              child: const Icon(
                Icons.edit,
                size: 30.0,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 10,),
            GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(.4),
              ),
              child: const Icon(
                Icons.close,
                size: 30.0,
                color: Colors.white,
              ),
            ),
          )
        ],
    );
  }

    openMediafiles(BuildContext context) {
    final theme = Theme.of(context);
    {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
            padding: EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Profile Photo",
                style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                    SizedBox(
                        height: ScreenSpace.padingHeight(context) * 0.13,
                        width: ScreenSpace.width(context) * 0.35,
                        child: IconButton(
                          color: theme.primaryColor,
                          onPressed: () {
                            context.read<MembersCon>().imagetoBinary(ImageSource.gallery);
                            Navigator.pop(context);
                          },
                          icon: Column(
                            children: [
                              Icon(
                                Icons.image,
                                size: 60,
                              ),
                               Text("Gallery")
                            ],
                          ),
                        )),
          
                         SizedBox(
                    height: ScreenSpace.padingHeight(context) * 0.13,
                    width: ScreenSpace.width(context) * 0.4,
                    child: IconButton(
                      color: theme.primaryColor,
                      onPressed: () {
                  context.read<MembersCon>().imagetoBinary(ImageSource.camera);
                        Navigator.pop(context);
                      },
                      icon: Column(
                        children: [
                          Icon(
                            Icons.add_a_photo,
                            size: 60,
                          ),
                           Text("Camera")
                        ],
                      ),
                    ))
                  ],
                ),
               
              ],
            ),
          );
        },
      );
    }
  }
}
