// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/png
  $AssetsImagesPngGen get png => const $AssetsImagesPngGen();

  /// Directory path: assets/images/svg
  $AssetsImagesSvgGen get svg => const $AssetsImagesSvgGen();
}

class $AssetsImagesPngGen {
  const $AssetsImagesPngGen();

  /// File path: assets/images/png/background.png
  AssetGenImage get background =>
      const AssetGenImage('assets/images/png/background.png');

  /// File path: assets/images/png/dnpay_icon.png
  AssetGenImage get dnpayIcon =>
      const AssetGenImage('assets/images/png/dnpay_icon.png');

  /// File path: assets/images/png/dnpay_icon_with_name.png
  AssetGenImage get dnpayIconWithName =>
      const AssetGenImage('assets/images/png/dnpay_icon_with_name.png');

  /// File path: assets/images/png/en_icon.png
  AssetGenImage get enIcon =>
      const AssetGenImage('assets/images/png/en_icon.png');

  /// File path: assets/images/png/icon_lock_password.png
  AssetGenImage get iconLockPassword =>
      const AssetGenImage('assets/images/png/icon_lock_password.png');

  /// File path: assets/images/png/lock.png
  AssetGenImage get lock => const AssetGenImage('assets/images/png/lock.png');

  /// File path: assets/images/png/nav_background.png
  AssetGenImage get navBackground =>
      const AssetGenImage('assets/images/png/nav_background.png');

  /// File path: assets/images/png/vi_icon.png
  AssetGenImage get viIcon =>
      const AssetGenImage('assets/images/png/vi_icon.png');

  /// File path: assets/images/png/vip.png
  AssetGenImage get vip => const AssetGenImage('assets/images/png/vip.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    background,
    dnpayIcon,
    dnpayIconWithName,
    enIcon,
    iconLockPassword,
    lock,
    navBackground,
    viIcon,
    vip,
  ];
}

class $AssetsImagesSvgGen {
  const $AssetsImagesSvgGen();

  /// File path: assets/images/svg/DNPAY_cur.svg
  SvgGenImage get dNPAYCur =>
      const SvgGenImage('assets/images/svg/DNPAY_cur.svg');

  /// File path: assets/images/svg/add_image_icon.svg
  SvgGenImage get addImageIcon =>
      const SvgGenImage('assets/images/svg/add_image_icon.svg');

  /// File path: assets/images/svg/application_icon.svg
  SvgGenImage get applicationIcon =>
      const SvgGenImage('assets/images/svg/application_icon.svg');

  /// File path: assets/images/svg/arrow_back_icon.svg
  SvgGenImage get arrowBackIcon =>
      const SvgGenImage('assets/images/svg/arrow_back_icon.svg');

  /// File path: assets/images/svg/back_icon.svg
  SvgGenImage get backIcon =>
      const SvgGenImage('assets/images/svg/back_icon.svg');

  /// File path: assets/images/svg/background_gradient.svg
  SvgGenImage get backgroundGradient =>
      const SvgGenImage('assets/images/svg/background_gradient.svg');

  /// File path: assets/images/svg/calendar_.svg
  SvgGenImage get calendar =>
      const SvgGenImage('assets/images/svg/calendar_.svg');

  /// File path: assets/images/svg/clock_.svg
  SvgGenImage get clock => const SvgGenImage('assets/images/svg/clock_.svg');

  /// File path: assets/images/svg/dnpay.svg
  SvgGenImage get dnpay => const SvgGenImage('assets/images/svg/dnpay.svg');

  /// File path: assets/images/svg/dnpay_icon.svg
  SvgGenImage get dnpayIcon =>
      const SvgGenImage('assets/images/svg/dnpay_icon.svg');

  /// File path: assets/images/svg/edit_icon.svg
  SvgGenImage get editIcon =>
      const SvgGenImage('assets/images/svg/edit_icon.svg');

  /// File path: assets/images/svg/en_icon.svg
  SvgGenImage get enIcon => const SvgGenImage('assets/images/svg/en_icon.svg');

  /// File path: assets/images/svg/home_icon.svg
  SvgGenImage get homeIcon =>
      const SvgGenImage('assets/images/svg/home_icon.svg');

  /// File path: assets/images/svg/loading_spinner.svg
  SvgGenImage get loadingSpinner =>
      const SvgGenImage('assets/images/svg/loading_spinner.svg');

  /// File path: assets/images/svg/location_icon.svg
  SvgGenImage get locationIcon =>
      const SvgGenImage('assets/images/svg/location_icon.svg');

  /// File path: assets/images/svg/no_data_icon.svg
  SvgGenImage get noDataIcon =>
      const SvgGenImage('assets/images/svg/no_data_icon.svg');

  /// File path: assets/images/svg/person_.svg
  SvgGenImage get person => const SvgGenImage('assets/images/svg/person_.svg');

  /// File path: assets/images/svg/search_icon.svg
  SvgGenImage get searchIcon =>
      const SvgGenImage('assets/images/svg/search_icon.svg');

  /// File path: assets/images/svg/sell_icon.svg
  SvgGenImage get sellIcon =>
      const SvgGenImage('assets/images/svg/sell_icon.svg');

  /// File path: assets/images/svg/sms.svg
  SvgGenImage get sms => const SvgGenImage('assets/images/svg/sms.svg');

  /// File path: assets/images/svg/unlock.svg
  SvgGenImage get unlock => const SvgGenImage('assets/images/svg/unlock.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    dNPAYCur,
    addImageIcon,
    applicationIcon,
    arrowBackIcon,
    backIcon,
    backgroundGradient,
    calendar,
    clock,
    dnpay,
    dnpayIcon,
    editIcon,
    enIcon,
    homeIcon,
    loadingSpinner,
    locationIcon,
    noDataIcon,
    person,
    searchIcon,
    sellIcon,
    sms,
    unlock,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
