class CustomerWriteParams {
  const CustomerWriteParams({
    required this.name,
    this.phone,
  });

  final String name;
  final String? phone;

  Map<String, dynamic> toJson() => {
        'name': name,
        if (phone != null) 'phone': phone,
      };
}
