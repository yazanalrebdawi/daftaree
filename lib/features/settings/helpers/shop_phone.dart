/// Displays a stored `09XXXXXXXX` phone as `0912 345 678`.
String formatShopPhone(String phone) {
  final digits = phone.replaceAll(RegExp(r'\D'), '');
  if (digits.length == 10 && digits.startsWith('09')) {
    return '${digits.substring(0, 4)} ${digits.substring(4, 7)} ${digits.substring(7)}';
  }
  return phone;
}
