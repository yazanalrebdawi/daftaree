import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:daftare/features/home/presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/presentation/widgets/change_password_dialog.dart';
import 'package:daftare/features/settings/presentation/widgets/delete_account_sheet.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_account_section.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_currency_section.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_header.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_profile_card.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_shop_section.dart';

void openSettings(BuildContext context) {
  final settingsBloc = context.read<SettingsBloc>();
  final exchangeRateBloc = context.read<ExchangeRateBloc>();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: settingsBloc),
          BlocProvider.value(value: exchangeRateBloc),
        ],
        child: const SettingsPage(),
      ),
    ),
  );
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final TextEditingController _shopNameController;
  late final TextEditingController _ownerNameController;
  late final FocusNode _shopNameFocus;
  late final FocusNode _ownerNameFocus;
  late BaseCurrency _currency;
  late bool _dualCurrencyEnabled;
  final _formKey = GlobalKey<FormState>();

  UserModel get _saved => context.read<SettingsBloc>().state.profile;

  bool get _isDirty {
    final saved = _saved;
    return _shopNameController.text.trim() != saved.shopName ||
        _ownerNameController.text.trim() != (saved.name ?? '') ||
        _currency != baseCurrencyFromCode(saved.defaultCurrency) ||
        _dualCurrencyEnabled != saved.dualCurrencyEnabled;
  }

  bool get _canSave =>
      _isDirty && _shopNameController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    final profile = context.read<SettingsBloc>().state.profile;
    _shopNameController = TextEditingController(text: profile.shopName);
    _ownerNameController = TextEditingController(text: profile.name ?? '');
    _shopNameFocus = FocusNode();
    _ownerNameFocus = FocusNode();
    _currency = baseCurrencyFromCode(profile.defaultCurrency);
    _dualCurrencyEnabled = profile.dualCurrencyEnabled;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<SettingsBloc>().add(
          SettingsSaveRequested(
            shopName: _shopNameController.text,
            ownerName: _ownerNameController.text,
            currency: _currency,
            dualCurrencyEnabled: _dualCurrencyEnabled,
          ),
        );
    setState(() {});
  }

  Future<void> _changePassword() async {
    final changed = await showChangePasswordDialog(context);
    if (!changed || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        content: Text(AppStrings.passwordChanged),
      ),
    );
  }

  void _confirmDelete() {
    AppBottomSheet.show(
      context,
      title: AppStrings.deleteAccountTitle,
      subtitle: AppStrings.deleteAccountConfirmBody,
      child: DeleteAccountSheet(
        onConfirm: () => context.go(AppRoutes.login),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            final profile = state.profile;
            return Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: ListView(
                padding: const EdgeInsets.all(AppSizes.pageGutter),
                children: [
                  SettingsHeader(onBack: () => Navigator.of(context).pop()),
                  const SizedBox(height: 16),
                  SettingsProfileCard(
                    shopName: profile.shopName,
                    phone: profile.phone,
                  ),
                  const SizedBox(height: 24),
                  SettingsShopSection(
                    shopNameController: _shopNameController,
                    ownerNameController: _ownerNameController,
                    phone: profile.phone,
                    shopNameFocus: _shopNameFocus,
                    ownerNameFocus: _ownerNameFocus,
                    onChanged: () => setState(() {}),
                  ),
                  const SizedBox(height: 24),
                  SettingsCurrencySection(
                    currency: _currency,
                    dualCurrencyEnabled: _dualCurrencyEnabled,
                    onCurrencyChanged: (currency) =>
                        setState(() => _currency = currency),
                    onDualCurrencyChanged: (enabled) =>
                        setState(() => _dualCurrencyEnabled = enabled),
                    onChangePassword: _changePassword,
                  ),
                  const SizedBox(height: 16),
                  UIButton.primary(
                    label: AppStrings.saveChanges,
                    expanded: true,
                    onPressed: _canSave ? _save : null,
                  ),
                  const SizedBox(height: 24),
                  SettingsAccountSection(
                    onLogout: () => context.go(AppRoutes.login),
                    onDeleteAccount: _confirmDelete,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _ownerNameController.dispose();
    _shopNameFocus.dispose();
    _ownerNameFocus.dispose();
    super.dispose();
  }
}
