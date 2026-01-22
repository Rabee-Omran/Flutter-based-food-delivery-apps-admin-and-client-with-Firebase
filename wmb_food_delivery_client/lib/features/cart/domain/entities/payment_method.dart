enum PaymentMethod {
  cash,
  card,
  paypal;

  String get toSerialization => name;

  static PaymentMethod fromSerialization(String value) {
    return PaymentMethod.values.firstWhere(
      (e) => e.name == value,
      orElse: () => PaymentMethod.cash,
    );
  }
}
