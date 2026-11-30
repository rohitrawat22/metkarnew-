import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:metkart_vendor/core/image_cache_manager.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
    this.cacheKey,
    this.fadeDuration = const Duration(milliseconds: 250),
  });

  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;
  final String? cacheKey; // use when URL has changing tokens/query params
  final Duration fadeDuration;

  @override
  Widget build(BuildContext context) {
    final fallback = _fallback(context);

    if (url == null || url!.trim().isEmpty) {
      return _clip(fallback);
    }

    // Decode at display size to save memory.
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final memW = (width != null && width!.isFinite)
        ? (width! * dpr).round()
        : null;
    final memH = (height != null && height!.isFinite)
        ? (height! * dpr).round()
        : null;

    return _clip(
      CachedNetworkImage(
        imageUrl: url!,
        cacheKey: cacheKey,
        cacheManager: AppImageCacheManager.instance,
        width: width,
        height: height,
        fit: fit,
        memCacheWidth: memW,
        memCacheHeight: memH,
        fadeInDuration: fadeDuration,
        placeholder: (_, __) => placeholder ?? _loading(context),
        errorWidget: (_, __, ___) => errorWidget ?? fallback,
      ),
    );
  }

  Widget _clip(Widget child) => borderRadius == null
      ? child
      : ClipRRect(borderRadius: borderRadius!, child: child);

  Widget _loading(BuildContext context) => Container(
    width: width,
    height: height,
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    alignment: Alignment.center,
    child: const SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    ),
  );

  Widget _fallback(BuildContext context) => Container(
    width: width,
    height: height,
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    alignment: Alignment.center,
    child: Icon(
      Icons.broken_image_outlined,
      color: Theme.of(context).colorScheme.outline,
    ),
  );
}

/// Circular avatar variant built on the same widget.
class AppNetworkAvatar extends StatelessWidget {
  const AppNetworkAvatar({super.key, required this.url, this.radius = 24});

  final String? url;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return AppNetworkImage(
      url: url,
      width: radius * 2,
      height: radius * 2,
      borderRadius: BorderRadius.circular(radius),
      errorWidget: Icon(Icons.person, size: radius),
    );
  }
}
