class InvoiceItemParams {
  const InvoiceItemParams({
    required this.description,
    required this.quantity,
    required this.unitPrice,
  });

  final String description;
  final String quantity;
  final String unitPrice;

  Map<String, dynamic> toJson() => {
        'description': description,
        'quantity': quantity,
        'unit_price': unitPrice,
      };
}
