/// Paths to the bundled asset files. Use these constants instead of typing
/// asset paths in widgets. Keep names in sync with the files in assets/icons/.
abstract final class AppAssets {
  static const String _icons = 'assets/icons';

  // Navigation icons (vector SVG)
  static const String iconHomeVector = '$_icons/home_vector.svg';
  static const String iconInvoicesVector = '$_icons/invoices_vector.svg';
  static const String iconCustomersVector = '$_icons/customers_vector.svg';
  static const String iconReportsVector = '$_icons/reports_vector.svg';

  // Raster images (PNG)
  static const String _raster = 'assets/raster';
  static const String rasterWalletChart = '$_raster/wallet_chart_raster.png';
}
