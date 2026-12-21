import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:daftare/core/theme/tokens/colors.dart';

class AppPaginationLoading extends StatelessWidget {
  const AppPaginationLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: SpinKitThreeInOut(
          size: 20,
          color: AppColors.primary,
          duration: Duration(milliseconds: 1000),
        ),
      ),
    );
  }
}
