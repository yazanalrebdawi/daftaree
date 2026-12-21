import 'package:equatable/equatable.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';

/// Shop profile for this session. Nothing is stored beyond it.
class SettingsState extends Equatable {
  const SettingsState({required this.profile});

  final UserModel profile;

  @override
  List<Object?> get props => [profile];
}
