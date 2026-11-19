enum NotificationType {
  sale,
  expense,
  payment,
  reminder,
  system;

  static NotificationType fromName(String? name) {
    return NotificationType.values.asNameMap()[name] ?? NotificationType.system;
  }
}
