import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A single-color SVG navigation icon tinted with [color].
class HomeNavIcon extends StatelessWidget {
  const HomeNavIcon({required this.asset, required this.color, super.key});

  final String asset;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
