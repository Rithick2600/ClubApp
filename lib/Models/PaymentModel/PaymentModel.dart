class PaymentModel {
  String title;
  double amount;
  String reference;
    String? fundId;
    String typeId;


  PaymentModel({
    required this.title,
    required this.amount,
    required this.reference,
        this.fundId,
    required this.typeId,
  });


}