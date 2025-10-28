// ignore_for_file: non_constant_identifier_names

class Voucher{
  String voucherNo;
  String Date;
  double amountPaid;
  String paidTo;
  int invoiceNo;
  String Date2;
  String amtInWords;
  String towards;
  String projectName;
  String modeofPayment; 

  Voucher({
   required this.Date,
   required this.Date2,
   required this.amountPaid,
   required this.amtInWords,
   required this.invoiceNo,
   required this.modeofPayment,
   required this.paidTo,
   required this.projectName,
   required this.towards,
   required this.voucherNo
  });
}