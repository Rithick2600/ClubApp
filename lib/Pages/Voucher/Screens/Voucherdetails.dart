// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_new, must_be_immutable, unnecessary_string_interpolations, prefer_interpolation_to_compose_strings


import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Pages/Voucher/Screens/NewVoucher.dart';
import 'package:clubapp/Widgets/CustomBtn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/VoucherController.dart';
import '../../../Widgets/NewAppBar.dart';
import '../../../Widgets/URlPDF.dart';

class VoucherDetailsPage extends StatelessWidget {
   VoucherDetailsPage({super.key, required this.titles,});

  final String titles;
// @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: appbarNew(titles,theme, context, ),//() { }
      body: SizedBox(
        width: ScreenSpace.width(context),
       // height: ScreenSpace.bodyheight(context),
        child: 
        SingleChildScrollView(
          child: Column(
            children: [
            SizedBox(height: ScreenSpace.bodyheight(context)*0.02,),
              Text(titles,
              style: theme.textTheme.headlineMedium,
              ),
            SizedBox(height: ScreenSpace.bodyheight(context)*0.01,),

 Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[0],
           keyboardType:TextInputType.number,
           readOnly: true,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Voucher No',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
      Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[1],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
              borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Date',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
          Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[2],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Amount Paid',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
        Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[3],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Invoice No',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
         Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[5],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Invoice Name',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
     SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
       
           Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[4],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Date',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
         SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
        //    Container(
        //   padding: EdgeInsets.all(10),
        //   child: TextFormField(
        //   controller: context.read<Vouchercont>().mycontroller[5],
        //   readOnly: true,
        //    keyboardType:TextInputType.number,
        //    decoration: InputDecoration(
        //      focusedBorder: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      enabledBorder: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      border: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      labelText:'Amount in Words',
        //      labelStyle:theme.textTheme.bodyMedium?.
        //      copyWith(
        //       color: theme.primaryColor
        //      )
        //    ),
        //     validator: (value) {
        //       if(value!.isEmpty){
        //           return "*Required";
        //       }
        //       return null;
        //     },
        //   ),
        // ),
        //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
        //    Container(
        //   padding: EdgeInsets.all(10),
        //   child: TextFormField(
        //   controller: context.read<Vouchercont>().mycontroller[6],
        //   readOnly: true,
        //    keyboardType:TextInputType.number,
        //    decoration: InputDecoration(
        //      focusedBorder: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      enabledBorder: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      border: UnderlineInputBorder(
        //        borderSide: BorderSide(color: theme.primaryColor)
        //      ),
        //      labelText:'Towards',
        //      labelStyle:theme.textTheme.bodyMedium?.
        //      copyWith(
        //       color: theme.primaryColor
        //      )
        //    ),
        //     validator: (value) {
        //       if(value!.isEmpty){
        //           return "*Required";
        //       }
        //       return null;
        //     },
        //   ),
        // ),
        //  SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
           Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[7],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Project Name',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
         const SizedBox(height: 16.0),

 
        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
           Container(
          padding: EdgeInsets.all(10),
          child: TextFormField(
          controller: context.read<Vouchercont>().mycontroller[8],
          readOnly: true,
           keyboardType:TextInputType.number,
           decoration: InputDecoration(
             focusedBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             enabledBorder: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             border: UnderlineInputBorder(
               borderSide: BorderSide(color: theme.primaryColor)
             ),
             labelText:'Mode of Payment',
             labelStyle:theme.textTheme.bodyMedium?.
             copyWith(
              color: theme.primaryColor
             )
           ),
            validator: (value) {
              if(value!.isEmpty){
                  return "*Required";
              }
              return null;
            },
          ),
        ),
         const SizedBox(height: 16.0),

      SizedBox(
                          width: ScreenSpace.width(context),
                          height: context.watch<Vouchercont>().selectedvoucher!.voucherMediaMaps.isNotEmpty?
                          ScreenSpace.bodyheight(context)*0.15:0,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: context.watch<Vouchercont>().selectedvoucher!.voucherMediaMaps.isNotEmpty?
                    context.watch<Vouchercont>().selectedvoucher!.voucherMediaMaps .length:0,
                    itemBuilder: (BuildContext context, int index) {
                      return  Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: ScreenSpace.width(context)*0.02
                            ),
                                  width: ScreenSpace.width(context)*0.3,
                                 decoration: BoxDecoration(
                                  border: Border.all(color:Colors.white
                                   ),
                                 color: Colors.white),
                                  child: context.watch<Vouchercont>().selectedvoucher!.voucherMediaMaps [index].mediaType == 1? 
                                    Stack(
                                  children: [
                                    PDFViewerFromUrl(url: context.read<Vouchercont>().selectedvoucher!.voucherMediaMaps [index].mediaUrl,appbarreq:false,title: 'Voucher',),
                                 InkWell(
                                          onTap: (){
                                         //   st((){
                                           context.read<Vouchercont>().gotoviePage(context.read<Vouchercont>().selectedvoucher!.voucherMediaMaps [index]);
                                  }, 
                                     child: Container(
                                      width: ScreenSpace.width(context)*0.3,
                                height: ScreenSpace.bodyheight(context)*0.15,
                               // color: Colors.red,
                                     ),
                                     )
                                    
                                ],
                                )
                                  :
                                     InkWell(
                                      onTap:() {
                                      context.read<Vouchercont>().  gotoMedia(context.read<Vouchercont>().selectedvoucher!.voucherMediaMaps);
                                      },
                                       child:  Image.network( 
                                        context.read<Vouchercont>().selectedvoucher!.voucherMediaMaps [index].mediaUrl,
                                  fit:BoxFit.cover,
                                  width: ScreenSpace.width(context)*0.3 ,
                                  height: ScreenSpace.bodyheight(context)*0.15,)
                                     ) ,
                                );
                    },
                  ),
                ), 
        SizedBox(height: ScreenSpace.bodyheight(context)*0.01),
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //    horizontal: ScreenSpace.width(context)*0.03),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //         CustomBtn(
        //           width: ScreenSpace.width(context)*0.4,
        //           label: 'Save', 
        //           isclicked:  false,
        //           onTap: () {  },
        //           ),
        //       //  CustomBtn(
        //       //     width: ScreenSpace.width(context)*0.3,
        //       //     label: 'Clear', 
        //       //     isclicked:  false,
        //       //     onTap: () {  },
        //       //     ),
        //            CustomBtn(
        //           width: ScreenSpace.width(context)*0.4,
        //           label: 'Print', 
        //           isclicked:  false,
        //           onTap: () {  },
        //           ),
        //     ],
        //   ),
        // ),
          SizedBox(height: ScreenSpace.bodyheight(context)*0.04),
            ],
          ),
        ),
      ),
      
   floatingActionButton: Padding(
            padding: const EdgeInsets.only(bottom: 50.0),
     child: FloatingActionButton(onPressed: (){
   Get.to(()=> VoucherNewPage
   //VoucherEditPage
   (titles: 'voucher Edit',
    voucher: 
    context.read<Vouchercont>().selectedvoucher!
    ))!.then((value) {
      context.read<Vouchercont>().refreshafterUpdate();
    });
     },
     child: Icon(Icons.edit),
     ),
   ),   
      );
  }

    ClipRRect _postImagesPager() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(20.0),
        bottomRight: Radius.circular(20.0),
      ),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: PageView.builder(
          pageSnapping: true,
          itemCount:2,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
               // cubit.photoBrowser(context, state.postImages[index]);
              },
              child: Image.asset(
                "assets/books.webp",
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }
}