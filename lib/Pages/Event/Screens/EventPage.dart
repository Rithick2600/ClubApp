// // ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new


// import 'package:clubapp/Constant/ScreenSpace.dart';
// import 'package:clubapp/Controllers/EventsController.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../Widgets/NewAppBar.dart';
// import '../../../Widgets/SearchWidget.dart';
// // import '../Widgets/post_tileBooks.dart';
// import '../Widgets/EventCard.dart';

// class EventsPage extends StatefulWidget {
//    const EventsPage({super.key, required this.titles});
//   final String titles;
//   @override
//   State<EventsPage> createState() => _EventsPageState();
// }

// class _EventsPageState extends State<EventsPage> {
// @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//       context.read<EventControler>().restetAll();
//     });
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       appBar: appbarNew(widget.titles, theme, context, ),
//       body: 
//       context.watch<EventControler>().eventlist.isEmpty?
//       Center(child: CircularProgressIndicator(),)
//       :
//       Container(
//         width: ScreenSpace.width(context),
//               padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             SearchWidget(theme: theme, cont:  context.read<EventControler>().searchTxtCont, filter: () {  },),
//             SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
//             Expanded(
//               child: RefreshIndicator(
//                     onRefresh: () {
//                       return context
//                           .read<EventControler>()
//                           .swipeRefreshIndiactor();
//                     },
//                 child: ListView.builder(
//                   shrinkWrap: true,
//                   itemCount:  context.watch<EventControler>().filtereventlist.length,
//                   itemBuilder: (BuildContext context, int index) {
//                     final post = context.read<EventControler>().filtereventlist[index];
//                     return PostEventTile(
//                                   post,
//                                   callback: () {
//                                     context.read<EventControler>().detialsPage(post); 
//                                   } 
//                                 );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ));
//   }
// }

