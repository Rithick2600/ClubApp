// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors



import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/BookController.dart';

class NewBookCard extends StatelessWidget {
  const NewBookCard({super.key, required this.post, required this.callback});
  //final BookByPidm post;
 final BookMerge post;
  final void Function() callback;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.titleSmall;
    
    return GestureDetector(
     // onTap: callback,
      child: Container(
        margin: const EdgeInsets.all(5.0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20.0)),
          color: theme.cardColor,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    bottomLeft: Radius.circular(20.0),
                  ),
                  child: 
                  Container(
                    width: 120,
                      height: 120,
                      padding: EdgeInsets.all(25),
                      color: Colors.grey[200],
                    child: Image.asset(
                      "assets/stackbooks.png",
                      fit: BoxFit.cover,
                      
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 5.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: ScreenSpace.width(context)*0.478,
                          child: Text(
                            post.title.toString(),
                            style: titleSmallTextStyle?.copyWith(
                              color: post.isUnseen == true?
                                         theme.primaryColor :
                                          Colors.black
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
            
                post.isUnseen == true?
                       Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    color: Colors.red[50],
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(6),
                                      //topRight: Radius.circular(6),
                                      //bottomLeft: Radius.circular(6),
                                      topLeft: Radius.circular(6),
                                    ),
                                    border: Border.all(
                                        color: Colors.red, width: 0.2)),
                                child: Text(
                                  'New',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold),
                                ),
                              ):SizedBox()         
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    Column(
                      children: generate(context),
                    )
                  ],
                ),
            ),
          ],
        ),
      ),);
  }

  List<Widget> generate(BuildContext context){
      final theme = Theme.of(context);
    final bodyMediumTextStyle = theme.textTheme.bodyMedium;
    

    return  List.generate(post.data.length,(index){
            return InkWell(
              onTap: (){
                   context.read<Bookcontroller>().viewDtailsPage(
                    post.data[index]
                   );
              },
              child: Container(
                 padding: EdgeInsets.all(5),
                   margin: const EdgeInsets.all(5.0),
                decoration: BoxDecoration(
                  color: post.data[index].viewedByMember == 0?
                  theme.primaryColor.withOpacity(0.08)
                  :theme.cardColor,

                  border: Border.all(
                    color:
                    //post.data[index].viewedByMember == 0?
                    theme.primaryColor,
                    //theme.cardColor,
                    width: 0.5
                  ),
                  borderRadius:BorderRadius.circular(8)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Text(
                     context.read<Bookcontroller>().getrichTextData(post.data[index].description.toString()),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.black87
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // const SizedBox(height: 3.0),
                      Row(
                        children: [
                          Icon(
                            Icons.today,
                            size: 20.0,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                          context.read<Bookcontroller>().config.
                          alignDateT(post.data[index].createdOn.toString()),// "12-06-2023",
                            style: bodyMediumTextStyle,
                          ),
                          // const SizedBox(width: 8.0),
                          // Icon(
                          //   Icons.comment,
                          //   size: 20.0,
                          //   color: theme.colorScheme.primary,
                          // ),
                          // const SizedBox(width: 8.0),
                          // Text(
                          //   post.commentsCount.toString(),
                          //   style: bodyMediumTextStyle,
                          // ),
                          const SizedBox(width: 8.0),
                          Icon(
                            Icons.remove_red_eye,
                            size: 20.0,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            post.data[index].bookLikecount.toString(),
                            style: bodyMediumTextStyle,
                          ),

                          
                        ],
                      ),
                      // index == post.data.length -1 ? SizedBox():
                      // Divider(
                      //   color: Colors.black54,
                      // ),
                      // const SizedBox(height: 16.0),
                  ],
                ),
              ),
            );
          });
  
  }
}