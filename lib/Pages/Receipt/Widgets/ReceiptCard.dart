// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'dart:typed_data';

import 'package:clubapp/Constant/ScreenSpace.dart';
import 'package:clubapp/Controllers/ReceiptController.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import '../../../Models/ServiceModels/RecieptModel/GetAllReceipt.dart';
import 'package:pdf/widgets.dart' as pw;

class PostTileReciept extends StatelessWidget {
  final RecieptGetAll voucher;
  final void Function() callback;

  const PostTileReciept(
    this.voucher, {
    required this.callback,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleSmallTextStyle = theme.textTheme.titleSmall;

    return GestureDetector(
      onTap: callback,
      child: Container(
        margin: const EdgeInsets.all(5.0),
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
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
                  child: Image.asset(
                    "assets/receipt.jpeg",
                    fit: BoxFit.cover,
                    width: ScreenSpace.width(context) * 0.2,
                    height: ScreenSpace.bodyheight(context) * 0.1,
                  ),
                ),
              ],
            ),
            SizedBox(width: ScreenSpace.width(context) * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: ScreenSpace.width(context) * 0.43,
                        //  color: Colors.red,

                        child: Container(
                          width: ScreenSpace.width(context) * 0.3,
                          child: Text(
                            "Reciept No: " + voucher.receiptNo.toString(),
                            style: titleSmallTextStyle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Container(
                        width: ScreenSpace.width(context) * 0.22,
                        alignment: Alignment.centerRight,
                        child: Text(
                          context
                              .read<ReceiptCon>()
                              .config
                              .alignDateT(voucher.donationDt.toString()),
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: ScreenSpace.width(context) * 0.4,
                        //   color: Colors.red,
                        child: Text(
                          "Donor Name: " + voucher.name.toString(),
                          style: titleSmallTextStyle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        width: ScreenSpace.width(context) * 0.25,
                        //color: Colors.red,
                        alignment: Alignment.centerRight,
                        child: Text(
                          voucher.amount.toString(),
                          style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        voucher.referanceProjectName.toString(),
                        style: titleSmallTextStyle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      IconButton(
                          color: Colors.grey,
                          onPressed: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ReceiptPDF(
                                        title: 'Receipt',
                                        pdfData: voucher,
                                      )),
                            );
                            // final pdf = pw.Document();

                            // pdf.addPage(
                            //   pw.Page(
                            //     build: (pw.Context context) => pw.Center(
                            //       child: pw.Text('Hello World!'),
                            //     ),
                            //   ),
                            // );

                            // final file = File('example.pdf');
                            // await file.writeAsBytes(await pdf.save());
                          },
                          icon: Icon(Icons.picture_as_pdf_sharp))
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReceiptPDF extends StatefulWidget {
  const ReceiptPDF({Key? key, required this.title, required this.pdfData})
      : super(key: key);
  final String title;
  final RecieptGetAll pdfData;

  @override
  State<ReceiptPDF> createState() => _ReceiptPDFState();
}

class _ReceiptPDFState extends State<ReceiptPDF> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
      ),
      body: PdfPreview(
        build: (format) => _generatePdf(format, widget.title, widget.pdfData),
      ),
    );
  }

  Future<Uint8List> _generatePdf(
      PdfPageFormat format, String title, RecieptGetAll pdfData) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    // final font = await PdfGoogleFonts.nunitoExtraLight();

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        build: (context) {
          return pw.Column(
            children: [
              pw.SizedBox(
                width: double.infinity,
                child:
                    pw.Text('Inner wheel club of Coimbatore charitable trust',
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 18,
                        )),
              ),
              pw.SizedBox(
                width: double.infinity,
                child: pw.Text('Receipt',
                    textAlign: pw.TextAlign.center,
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 16,
                    )),
              ),
              pw.SizedBox(
                height: 30,
              ),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Receipt No',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.receiptNo}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Project name',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.referanceProjectName}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),

              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Date',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.donationDt}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Amount Received',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.amount}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Donor name ',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.name}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Address',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.address}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('City',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.city}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Pincode',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.pinCode}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Mobile',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.mobileNo}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('Email ',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.email}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Container(
                width: double.infinity,
                child: pw.Row(
                  // mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 100,
                        child: pw.Text('payment Mode',
                            style: pw.TextStyle(
                              fontSize: 15,
                            ))),
                    pw.SizedBox(width: 20),
                    pw.Text(':',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                    pw.SizedBox(width: 10),
                    pw.Text('${pdfData.modeOfPayment}',
                        style: pw.TextStyle(
                          fontSize: 15,
                        )),
                  ],
                ),
              ),

              // pw.Flexible(child: pw.FlutterLogo()),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}

// class Pdfmodel {
//   String? receiptNo;
//   String? projectName;
//   String? date;
//   String? amount;
//   String? donorName;
//   String? address;
//   String? city;
//   String? pincode;
//   String? mobile;
//   String? email;
//   String? paymentMode;

//   Pdfmodel({
//     this.receiptNo,
//     this.projectName,
//     this.date,
//     this.amount,
//     this.donorName,
//     this.address,
//     this.city,
//     this.pincode,
//     this.mobile,
//     this.email,
//     this.paymentMode,
//   });
// }
