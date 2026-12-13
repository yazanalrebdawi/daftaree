import 'package:daftare/core/theme/tokens/colors.dart';
import 'package:daftare/core/theme/tokens/duration.dart';
import 'package:daftare/core/theme/tokens/gradient.dart';
import 'package:daftare/core/theme/tokens/padding.dart';
import 'package:daftare/core/theme/tokens/radius.dart';
import 'package:daftare/core/theme/tokens/shadow.dart';
import 'package:daftare/core/theme/tokens/sizes.dart';
import 'package:daftare/core/theme/tokens/typography.dart';

export 'package:daftare/core/theme/tokens/colors.dart';
export 'package:daftare/core/theme/tokens/duration.dart';
export 'package:daftare/core/theme/tokens/gradient.dart';
export 'package:daftare/core/theme/tokens/padding.dart';
export 'package:daftare/core/theme/tokens/radius.dart';
export 'package:daftare/core/theme/tokens/shadow.dart';
export 'package:daftare/core/theme/tokens/sizes.dart';
export 'package:daftare/core/theme/tokens/typography.dart';

/// Design system entry point. Each file in `tokens/` is imported and exported here.
class UI {
  UI._();

  static const colors = UIColors();
  static const duration = UIDuration();
  static const gradient = UIGradient();
  static const padding = UIPadding();
  static const radius = UIRadius();
  static const shadow = UIShadow();
  static const sizes = UISizes();
  static const spacing = UISpacing();
  static const typography = UITypography();
}
