import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Single place to control caching behaviour for all network images.
class AppImageCacheManager {
  AppImageCacheManager._();

  static const String _key = 'appImageCache';

  static final CacheManager instance = CacheManager(
    Config(
      _key,
      stalePeriod: const Duration(days: 14), // re-validate after 14 days
      maxNrOfCacheObjects: 300, // LRU-style cleanup beyond this
      repo: JsonCacheInfoRepository(databaseName: _key),
      fileService: HttpFileService(),
    ),
  );

  /// Download an image into the cache before it is needed.
  static Future<void> preload(String url) async {
    try {
      await instance.downloadFile(url);
    } catch (_) {
      /* ignore preload failures */
    }
  }

  /// Preload several images (e.g. for the next screen).
  static Future<void> preloadAll(Iterable<String> urls) =>
      Future.wait(urls.map(preload));

  /// Remove a single image from disk and memory.
  static Future<void> evict(String url) async {
    await instance.removeFile(url);
    await NetworkImage(url).evict();
  }

  /// Clear the whole disk cache plus Flutter's in-memory image cache.
  static Future<void> clearAll() async {
    await instance.emptyCache();
    PaintingBinding.instance.imageCache
      ..clear()
      ..clearLiveImages();
  }
}
