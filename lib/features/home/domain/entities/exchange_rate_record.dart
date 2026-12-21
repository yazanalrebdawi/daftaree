import 'package:equatable/equatable.dart';

/// One saved shop rate, kept as it was at [recordedAt].
class ExchangeRateRecord extends Equatable {
  const ExchangeRateRecord({
    required this.sypPerUsd,
    required this.recordedAt,
  });

  /// Syrian pounds for one US dollar.
  final int sypPerUsd;
  final DateTime recordedAt;

  @override
  List<Object?> get props => [sypPerUsd, recordedAt];
}
