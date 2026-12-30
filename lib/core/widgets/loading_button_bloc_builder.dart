import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';

class LoadingButtonBlocBuilder<B extends BlocBase<S>, S>
    extends StatelessWidget {
  const LoadingButtonBlocBuilder({
    super.key,
    required this.isLoadingFromState,
    required this.label,
    required this.onPressed,
    this.color,
    this.foregroundColor,
    this.labelStyle,
    this.expanded = true,
    this.loadingLabel,
  });

  final bool Function(S state) isLoadingFromState;
  final String label;
  final VoidCallback? onPressed;
  final Color? color, foregroundColor;
  final TextStyle? labelStyle;
  final bool expanded;
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      buildWhen: (previous, current) =>
          isLoadingFromState(previous) != isLoadingFromState(current),
      builder: (context, state) {
        final isLoading = isLoadingFromState(state);
        final buttonColor = color ?? UIColor.primary;

        return Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: buttonColor.withAlpha(127),
          ),
          child: UIButton.primary(
            label:
                isLoading ? (loadingLabel ?? AppStrings.commonLoading) : label,
            expanded: expanded,
            backgroundColor: buttonColor,
            foregroundColor: foregroundColor,
            labelStyle: labelStyle,
            onPressed: isLoading ? null : onPressed,
          ),
        );
      },
    );
  }
}
