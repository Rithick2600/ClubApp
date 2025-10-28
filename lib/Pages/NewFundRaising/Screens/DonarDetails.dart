// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors


import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/FundPCont.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../Members/widgets/SearchwidgetsMem.dart';

class DonarDetails extends StatefulWidget {
  const DonarDetails({super.key, required this.title});
  final String title;
  @override
  State<DonarDetails> createState() => _DonarDetailsState();
}

class _DonarDetailsState extends State<DonarDetails> {
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
        appBar: appbarNew(
         widget.title,
          theme,
          context,
        ),
        body: Container(
          padding: const EdgeInsets.all(8.0),
          width: ScreenSpace.width(context),
          height: ScreenSpace.bodyheight(context),
          child: Column(
            children: [
              SearchWidgetMember(
                  theme: theme,
                  cont: textEditingController,
                  filter: context.read<FunRsPCont>().filterListMembers),
              SizedBox(
                height: ScreenSpace.bodyheight(context) * 0.01,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: context.watch<FunRsPCont>().filterdonarsList.length,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      // margin: const EdgeInsets.only(bottom:10.0),
                      padding: EdgeInsets.symmetric(
                          vertical: ScreenSpace.bodyheight(context) * 0.01,
                          horizontal: ScreenSpace.width(context) * 0.01),
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10.0)),
                      ),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                      alignment: Alignment.center,
                                      width: ScreenSpace.bodyheight(context) *
                                          0.06,
                                      height: ScreenSpace.bodyheight(context) *
                                          0.06,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.grey[200]),
                                      padding: EdgeInsets.all(10),
                                      child: Center(
                                        child:
                                        Text((index +1).toString())
                                        //  Icon(
                                        //   Icons.account_circle_sharp,
                                        //   color: theme.primaryColor,
                                        //   size:
                                        //       ScreenSpace.bodyheight(context) *
                                        //           0.04,
                                        // ),
                                      )),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(width: ScreenSpace.width(context) * 0.06),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: ScreenSpace.width(context)*0.55,
                                child: Text(
                                 context.watch<FunRsPCont>().filterdonarsList[index].donarName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                         
                            Container(
                                alignment: Alignment.centerRight,
                                width: ScreenSpace.width(context)*0.2,
                             child: Text(
                                 context.watch<FunRsPCont>().filterdonarsList[index].donatedAmount.toStringAsFixed(2),
                                  style: theme.textTheme.bodyMedium
                                      ?.copyWith(color: Colors.grey),
                                ),
                           ),
                              

                        ],
                      ),
                    );
                  },
                ),
              ),

              Container(
                width: ScreenSpace.width(context),
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(

                      child: Text("Total amount: ",
                      style: theme.textTheme.titleLarge,
                      ),
                    ),
                    Container(child: 
                    Text('${context.watch<FunRsPCont>().totalPaidfund.toStringAsFixed(2)}',
                    style: theme.textTheme.titleLarge,)),
                  ],
                ),
              ),
                SizedBox(height: 20,),
            ],
          ),
        ));
  }
}
