// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, prefer_interpolation_to_compose_strings



import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/BookController.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';
import '../Widgets/NewBookCard.dart';

class BookPage extends StatefulWidget {
   const BookPage({super.key, required this.titles});
  final String titles;
  @override
  State<BookPage> createState() => _BookPageState();
}

class _BookPageState extends State<BookPage> {
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Bookcontroller>().restetAll();
    });
  }
    
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(widget.titles, theme, context, ),
      body: Container(
        width: ScreenSpace.width(context),
              padding: const EdgeInsets.all(8.0),
        child: 
        (context.watch<Bookcontroller>().book.isEmpty 
        )?
        Center(child: CircularProgressIndicator(),)
        :
        Column(
          children: [
            SearchWidgetMember(theme: theme, cont:  context.read<Bookcontroller>().searchTxtCont, 
            filter:context.read<Bookcontroller>().filterListNEw ,),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
            Expanded(
              child: RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<Bookcontroller>()
                          .swipeRefreshIndiactor();
                    },
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount:  context.watch<Bookcontroller>().filterbookmerge.length,
                  itemBuilder: (BuildContext context, int index) {
                   // final post = context.read<Bookcontroller>().filterbook[index].booksMasters;
                    //context.read<ProjectsCon>().getitemsPost[index];
                    return NewBookCard
                    //BookPostTile
                    (  callback: () async{
                                   context.read<Bookcontroller>().viewDtailsPage(
                                     context.read<Bookcontroller>().filterbook[index]
                                   );
                                  }, post: context.read<Bookcontroller>().filterbookmerge[index], 
                                );
                  },
                ),
              ),
            ),
          ],
        ),
      ));
  }
}

