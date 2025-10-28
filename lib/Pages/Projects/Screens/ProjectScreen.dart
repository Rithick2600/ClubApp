// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Members/widgets/SearchwidgetsMem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/ProjectsController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../Widgets/NewExpandedTileCard.dart';
// import '../Widgets/post_tile.dart';

class ProjectsPage2 extends StatefulWidget {
  const ProjectsPage2({super.key});

  @override
  State<ProjectsPage2> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage2> {
  TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProjectsCon>().restetAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: appbarNew(
          "Projects",
          theme,
          context,
        ), 
        body: (context.watch<ProjectsCon>().projectlist.isEmpty &&
        context.watch<ProjectsCon>().apicalled.isEmpty
        )
            ? Center(child: CircularProgressIndicator())
            : (context.watch<ProjectsCon>().projectlist.isEmpty &&
        context.watch<ProjectsCon>().apicalled.isNotEmpty
        )?
        Center(child: Text( context.read<ProjectsCon>().apicalled))
        :
            
            Container(
                width: ScreenSpace.width(context),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    SearchWidgetMember(
                        theme: theme,
                        cont: textEditingController,
                        filter: context.read<ProjectsCon>().filterList),
                    SizedBox(
                      height: ScreenSpace.bodyheight(context) * 0.01,
                    ),
                    Expanded(
                      child:  RefreshIndicator(
                    onRefresh: () {
                      return context
                          .read<ProjectsCon>()
                          .swipeRefreshIndiactor();
                    },
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: 
                           context
                              .watch<ProjectsCon>().filterProjectlist.length,
                          // context
                          //     .watch<ProjectsCon>()
                          //     .filterProjectlist
                          //     .length,
                          itemBuilder: (BuildContext context, int index) {
                            final post = 
                            context.read<ProjectsCon>()
                                .filterProjectlist[index];
                            // context
                            //     .read<ProjectsCon>()
                            //     .filterProjectlist[index];
                            return 
                            ProjectCardEp(post: post,
                            callback: (){},
                            );
                            // ProjectNewCard(
                            //   post: post, 
                            //   callback: (){
                            //     //  context.read<ProjectsCon>().callMediaApi(context
                            //     //   .read<ProjectsCon>()
                            //     //   .filterProjectMerge[index]);
                            //   });
                            // PostTile(post, callback: () {
                            //   context.read<ProjectsCon>().callMediaApi(context
                            //       .read<ProjectsCon>()
                            //       .filterProjectlist[index]);
                            // });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ));
  }
}
