# Assets

## Folders

- Vector icons (SVG) go in `assets/icons/`.
- Raster images (PNG, JPG, WebP) go in `assets/raster/`.
- Do not put assets anywhere else in the project.

## Naming

- Vector files end with `_vector`, for example `home_vector.svg`.
- Raster files end with `_raster`, for example `wallet_chart_raster.png`.
- Use lowercase snake_case.

## Constants

- Every asset path is defined once in `AppAssets` (`lib/core/constants/app_assets.dart`).
- Reference assets as `AppAssets.iconHomeVector` or `AppAssets.rasterWalletChart`. Never type an asset path in a widget.
- When you add a file, add its constant in the same change, in the matching section (vector or raster).
- Keep the folders listed in `pubspec.yaml` under `flutter > assets`.
