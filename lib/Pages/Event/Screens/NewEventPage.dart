
import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/EventsController.dart';
import 'package:clubapp/Pages/Event/Widgets/EventCard.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Widgets/SubscriptionTab.dart';

class TabEvent extends StatefulWidget {
  const TabEvent({super.key, required this.titles});
  final String titles;

  @override
  State<TabEvent> createState() => _TabEventState();
}

class _TabEventState extends State<TabEvent>  with TickerProviderStateMixin{
  TabController? controller;

@override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<EventControler>().restetAll();
    });
     controller = new TabController(vsync: this, length: 2, initialIndex: 0);
  }
  
   static const List<Tab> myTabs = <Tab>[
    Tab( text: 'Open Event'),
    Tab(text: 'Closed Event')
  ];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: appbarSubs(widget.titles, theme, context,
            controller: controller, myTabs: myTabs),
      body:
      
      TabBarView(
        controller: controller,
        children: [  
          OpenEvent(theme: theme),
          ClosedEvent(theme: theme,) 
      ]));
  }
}

class OpenEvent extends StatelessWidget {
  const OpenEvent({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return 
    
      context.watch<EventControler>().eventlist.isEmpty?
      Center(child: Text("No Events founds..!!"),):
    Container(
        width: ScreenSpace.width(context),
        padding: const EdgeInsets.all(8.0),
        child: Column(
    children: [
      SearchWidgetMember(theme: theme, 
      cont:  context.read<EventControler>().searchTxtCont,
       filter:context.read<EventControler>().filterOpen,),
      SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
      Expanded(
        child: RefreshIndicator(
              onRefresh: () {
                return context
                    .read<EventControler>()
                    .swipeRefreshIndiactor();
              },
          child: ListView.builder(
            shrinkWrap: true,
            itemCount:  context.watch<EventControler>().filtereventlist.length,
            itemBuilder: (BuildContext context, int index) {
              final post = context.read<EventControler>().filtereventlist[index];
              return PostEventTile(
                            post,
                            callback: () {
                              context.read<EventControler>().detialsPage(post); 
                            } 
                          );
            },
          ),
        ),
      ),
    ],
        ),
      );
  }
}


class ClosedEvent extends StatelessWidget {
  const ClosedEvent({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return 
     context.watch<EventControler>().eventlistClosed .isEmpty?
      Center(child: Text("No Closed Events founds..!!"),):
    Container(
        width: ScreenSpace.width(context),
        padding: const EdgeInsets.all(8.0),
        child: Column(
    children: [
      SearchWidgetMember(theme: theme, 
      cont:  context.read<EventControler>().searchTxtContClosed, 
      filter: context.read<EventControler>().filterClosed),
      SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),
      Expanded(
        child: RefreshIndicator(
              onRefresh: () {
                return context
                    .read<EventControler>()
                    .swipeRefreshIndiactor();
              },
          child: ListView.builder(
            shrinkWrap: true,
            itemCount:  context.watch<EventControler>().filtereventlistClosed.length,
            itemBuilder: (BuildContext context, int index) {
              final post = context.read<EventControler>().filtereventlistClosed[index];
              return PostEventTile(
                            post,
                            callback: () {
                              context.read<EventControler>().detialsPage(post); 
                            } 
                          );
            },
          ),
        ),
      ),
    ],
        ),
      );
  }
}


