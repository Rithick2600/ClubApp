// ignore_for_file: non_constant_identifier_names

class Receipt{
  String recipetNo;
  String Date;
  double amountReceived;
  String donorName;
  String address;
  String city;
  String pincode;
  String mobile;
  String email;
  String panNo;
  String amountinWords; 
  String towards; 
  String projectName; 
  String modeofPayment; 



  Receipt({
   required this.Date,
   required this.city,
   required this.amountReceived,
   required this. pincode,
   required this.address,
   required this.modeofPayment,
   required this.donorName,
   required this.projectName,
   required this.towards,
   required this.recipetNo,
   required this.amountinWords,
   required this.email,
   required this.mobile,
   required this.panNo
  });
}