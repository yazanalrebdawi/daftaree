class DeleteAccountParams {
  const DeleteAccountParams({required this.password});

  final String password;

  Map<String, dynamic> toJson() => {'password': password};
}
