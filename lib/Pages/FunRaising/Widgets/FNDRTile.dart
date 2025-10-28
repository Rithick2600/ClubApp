// // ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_interpolation_to_compose_strings, avoid_unnecessary_containers

// import 'package:clubapp/Constant/ScreenSpace.dart';
// import 'package:flutter/material.dart';
// import 'package:percent_indicator/percent_indicator.dart';
// import 'package:provider/provider.dart';
// import '../../../Controllers/FundPCont.dart';
// import '../../../Models/ServiceModels/FundModel/FundModel.dart';
// import 'AmountDialog.dart';

// class PostTileFundRaise extends StatelessWidget {
//   final FundByPidm post;
//   final void Function() callback;

//   const PostTileFundRaise(
//     this.post, {
//     required this.callback,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final titleSmallTextStyle = theme.textTheme.titleSmall;
//     final bodyMediumTextStyle = theme.textTheme.bodyMedium;

//     return GestureDetector(
//       onTap: callback,
//       child: Container(
//         margin: const EdgeInsets.all(5.0),
//         decoration: BoxDecoration(
//           borderRadius: const BorderRadius.all(Radius.circular(20.0)),
//           color: theme.cardColor,
//         ),
//         child: Row(
//           children: [
//             Stack(
//               children: [
//                 ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(20.0),
//                     bottomLeft: Radius.circular(20.0),
//                   ),
//                   child: Container(
//                     width: 120,
//                     height: 120,
//                     padding: EdgeInsets.all(25),
//                     color: Colors.grey[200],
//                     child: 
//                     post.media_Url == 'null'?
//                     Image.asset(
//                       "assets/earnings.png",
//                       fit: BoxFit.cover,
//                     ):
//                     Image.network(post.media_Url,
//                       fit: BoxFit.cover,
//                     )
//                     ,
//                   ),
//                 ),
//                 // Visibility(
//                 //   visible: post.isBookmarked,
//                 //   child: Positioned(
//                 //     left: 8.0,
//                 //     top: 8.0,
//                 //     child: Icon(
//                 //       Icons.bookmark,
//                 //       color: theme.colorScheme.primary,
//                 //     ),
//                 //   ),
//                 // ),
//               ],
//             ),
//             const SizedBox(width: 8.0),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Text(
//                     post.title,
//                     style: titleSmallTextStyle?.copyWith(
//                         color: post.viewedByMember == 0?
//                  theme.primaryColor :
//                   Colors.black
//                       ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 8.0),
//                   Text(
//                      context.read<FunRsPCont>().getrichTextData(post.description.toString()),
//                   //  post.description,
//                     style: bodyMediumTextStyle,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 8.0),
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.today,
//                         size: 20.0,
//                         color: theme.colorScheme.primary,
//                       ),
//                       const SizedBox(width: 8.0),
//                       Text(
//                         context
//                             .read<FunRsPCont>()
//                             .config
//                             .alignDateT(post.createdOn.toString()),
//                         style: bodyMediumTextStyle,
//                       ),
//                       const SizedBox(width: 8.0),
//                       Icon(
//                         Icons.comment,
//                         size: 20.0,
//                         color: theme.colorScheme.primary,
//                       ),
//                       const SizedBox(width: 8.0),
//                       Text(
//                         post.commentsCnt.toString(),
//                         style: bodyMediumTextStyle,
//                       ),
//                       const SizedBox(width: 8.0),
//                       Icon(
//                         Icons.remove_red_eye,
//                         size: 20.0,
//                         color: theme.colorScheme.primary,
//                       ),
//                       const SizedBox(width: 8.0),
//                       Text(
//                         post.viewCnt.toString(),
//                         style: bodyMediumTextStyle,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8.0),
//                   SizedBox(
//                     width: ScreenSpace.width(context) * 0.45,
//                     child: LinearPercentIndicator(
//                       padding: EdgeInsets.zero,
//                       percent:// post.percent
                      
//                       1.6 / 100,
//                       backgroundColor: Colors.black54,
//                       progressColor: Colors.amber,
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           Text(
//                             '${post.percent}' + " % Donated",
//                             style: bodyMediumTextStyle,
//                           ),
//                           Text(" / "),
//                           Text(
//                             '${post.projectValue}', // post.totalDonate!.toStringAsFixed(0),
//                             style: bodyMediumTextStyle,
//                           ),
//                         ],
//                       ),
//                       //  SizedBox(width: ScreenSpace.width(context)*0.02,),
//                     ],
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Container(
//                         width: ScreenSpace.width(context) * 0.23,
//                         child: ElevatedButton(
//                             onPressed: () {
//                               // showDialog(context);
//         context.read<FunRsPCont>().resetdialog();                       
//                                showDialog<dynamic>(
//         context: context,
//         builder: (_) {
        
//           return  AmountDialog(  id: post.id, titlel: post.title,);
//         }).then((value) {
//          context.read<FunRsPCont>().refreshList();
//         });
                         
//                             },
//                             child: Text(
//                               'Donate',
//                               style: theme.textTheme.bodySmall
//                                   ?.copyWith(color: Colors.white),
//                             )),
//                       ),
//                       SizedBox(
//                         width: ScreenSpace.width(context) * 0.05,
//                       ),
//                       Container(
//                         width: ScreenSpace.width(context) * 0.23,
//                         child: ElevatedButton(
//                             onPressed: () {},
//                             child: Text(
//                               'Share',
//                               style: theme.textTheme.bodySmall
//                                   ?.copyWith(color: Colors.white),
//                             )),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8.0),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // showDialog(BuildContext context, int id) {
//   //   final theme = Theme.of(context);
//   //   Get.defaultDialog(content: Container(
//   //     width: ScreenSpace.width(context),
//   //     height: ScreenSpace.bodyheight(context)*0.5,
//   //     child: Form(
//   //       key:context.read<FunRsPCont>().formkeyDialog,
//   //       child: Column(
//   //         children: [
//   //           Container(
//   //                         padding: EdgeInsets.all(10),
//   //                         child: TextFormField(
//   //                        controller: context.read<FunRsPCont>().mycontroller[0],
//   //                          decoration: InputDecoration(
//   //                            focusedBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            enabledBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            border: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            labelText:'Amount',
//   //                            labelStyle:theme.textTheme.bodyMedium?.
//   //                            copyWith(
//   //                             color: theme.primaryColor
//   //                            )
//   //                          ),
//   //                           validator: (value) {
//   //                             if(value!.isEmpty){
//   //                     return "*Required";
//   //                             }
//   //                             return null;
//   //                           },
//   //                         ),
//   //                       ),
//   //                        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
//   //              Container(
//   //                         padding: EdgeInsets.all(10),
//   //                         child: TextFormField(
//   //                        controller: context.read<FunRsPCont>().mycontroller[0],
//   //                          decoration: InputDecoration(
//   //                            focusedBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            enabledBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            border: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            labelText:'Reference No',
//   //                            labelStyle:theme.textTheme.bodyMedium?.
//   //                            copyWith(
//   //                             color: theme.primaryColor
//   //                            )
//   //                          ),
//   //                     //       validator: (value) {
//   //                     //         if(value!.isEmpty){
//   //                     // return "*Required";
//   //                     //         }
//   //                     //         return null;
//   //                     //       },
//   //                         ),
//   //                       ),
//   //                        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
//   //                          Container(
//   //                         padding: EdgeInsets.all(10),
//   //                         child: TextFormField(
//   //                        controller: context.read<FunRsPCont>().mycontroller[0],
//   //                          decoration: InputDecoration(
//   //                            focusedBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            enabledBorder: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            border: UnderlineInputBorder(
//   //                              borderSide: BorderSide(color: theme.primaryColor)
//   //                            ),
//   //                            labelText:'Remarks',
//   //                            labelStyle:theme.textTheme.bodyMedium?.
//   //                            copyWith(
//   //                             color: theme.primaryColor
//   //                            )
//   //                          ),
//   //                     //       validator: (value) {
//   //                     //         if(value!.isEmpty){
//   //                     // return "*Required";
//   //                     //         }
//   //                     //         return null;
//   //                     //       },
//   //                         ),
//   //                       ),
//   //                        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
//   //            Container(
//   //                       width: ScreenSpace.width(context),
//   //                       child: ElevatedButton(
//   //                           onPressed: () {
//   //                             context.read<FunRsPCont>().callPostCmt();
//   //                           },
//   //                           child: Text(
//   //                             'Donate',
//   //                             style: theme.textTheme.bodySmall
//   //                                 ?.copyWith(color: Colors.white),
//   //                           )),
//   //                     ),             
                                  
//   //         ],
//   //       ),
//   //     ),
//   //   ));
//   // }
// }
