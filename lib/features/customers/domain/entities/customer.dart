/// A shop customer and what they still owe, in US cents.
class Customer {
  const Customer({
    required this.id,
    required this.name,
    required this.balanceCents,
    required this.lastMovementAt,
  });

  final String id;
  final String name;
  final int balanceCents;
  final DateTime lastMovementAt;

  bool get owesMoney => balanceCents > 0;
}
