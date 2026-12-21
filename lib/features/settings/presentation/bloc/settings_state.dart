import 'package:equatable/equatable.dart';
import 'package:daftare/features/settings/domain/entities/shop_profile.dart';

/// Shop profile for this session. Nothing is stored beyond it.
class SettingsState extends Equatable {
  const SettingsState({required this.profile});

  final ShopProfile profile;

  @override
  List<Object?> get props => [profile];
}
