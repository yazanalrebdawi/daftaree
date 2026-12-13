import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/theme/app_theme.dart';
import 'package:daftare/core/theme/ui.dart';

class PhoneNumberTextField extends StatefulWidget {
  const PhoneNumberTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.onCountryCodeChanged,
    this.isNumberPrefix = false,
    this.withPhoneCall = true,
    this.autofocus = false,
    this.validator,
    this.hintText,
    this.textInputAction,
    this.onSubmitted,
    this.errorText,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool isNumberPrefix, withPhoneCall, autofocus;
  final String? hintText;
  final String? Function(String?)? validator;
  final ValueChanged<String?>? onCountryCodeChanged;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;

  @override
  State<PhoneNumberTextField> createState() => _PhoneNumberTextFieldState();
}

class _PhoneNumberTextFieldState extends State<PhoneNumberTextField> {
  static const String _defaultDialCode = '+963';
  static const String _syriaIsoCode = 'SY';

  CountryCode? _selectedCountry;

  String get _dialCode => _selectedCountry?.dialCode ?? _defaultDialCode;

  void _notifyFullPhone() {
    widget.onCountryCodeChanged?.call(widget.controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      keyboardType: TextInputType.phone,
      textInputAction: widget.textInputAction ?? TextInputAction.done,
      onFieldSubmitted: widget.onSubmitted,
      autofillHints: const [],
      style: UI.typography.body(const TextStyle(fontSize: 16)),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(ValidationManager.phoneMaxLength),
      ],
      onChanged: (_) => _notifyFullPhone(),
      validator: widget.validator,
      decoration: AppTheme.searchFieldDecoration(
        hintText: widget.hintText ?? '$_dialCode 9XX XXX XXX',
        errorText: widget.errorText,
        suffixIcon: IgnorePointer(
          child: CountryCodePicker(
            showFlag: true,
            hideMainText: true,
            enabled: false,
            padding: EdgeInsets.zero,
            margin: EdgeInsets.zero,
            onChanged: (countryCode) {
              setState(() => _selectedCountry = countryCode);
              _notifyFullPhone();
            },
            onInit: (countryCode) {
              _selectedCountry = countryCode;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                _notifyFullPhone();
              });
            },
            initialSelection: _syriaIsoCode,
            favorite: const [_syriaIsoCode],
            countryFilter: const [_syriaIsoCode],
            showCountryOnly: false,
            showOnlyCountryWhenClosed: false,
            alignLeft: false,
            builder: (countryCode) {
              final flagUri = countryCode?.flagUri;
              return IntrinsicWidth(
                child: Row(
                  children: [
                    const SizedBox(width: 10),
                    if (widget.withPhoneCall) ...[
                      Icon(
                        Icons.phone_outlined,
                        size: 18,
                        color: AppTheme.searchFieldIconColor(),
                      ),
                      const SizedBox(width: 10),
                    ],
                    const SizedBox(
                      height: 20,
                      child: VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: AppColors.line,
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (flagUri != null) ...[
                      Container(
                        width: 24,
                        height: 17,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(
                              flagUri,
                              package: 'country_code_picker',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (widget.isNumberPrefix)
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          _dialCode,
                          style: UI.typography.body(
                            const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    const SizedBox(width: 12),
                  ],
                ),
              );
            },
          ),
        ),
      ).copyWith(
        suffixIconConstraints: const BoxConstraints(
          minWidth: 0,
          minHeight: 0,
        ),
      ),
    );
  }
}
