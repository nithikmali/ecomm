import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';

/// Shared single-player service. Only one VideoPlayerController is kept alive at any time.
/// Cards subscribe to [controllerNotifier] and show the controller only when the
/// service's currentUrl matches their url.
class VideoService {
  VideoService._private();
  static final VideoService instance = VideoService._private();

  final ValueNotifier<VideoPlayerController?> controllerNotifier = ValueNotifier(null);
  String? currentUrl;
  Future<void>? _pendingInit;
  int _initAttempts = 0;
  static const int _maxRetries = 2;

  /// Play the provided url. Will dispose previous controller and initialize a new one.
  Future<void> play(String url) async {
    // If already playing same url and playing, no-op
    final existing = controllerNotifier.value;
    if (currentUrl == url && existing != null && existing.value.isInitialized) {
      if (!existing.value.isPlaying) {
        try {
          await existing.play();
        } catch (_) {}
      }
      return;
    }

    // If another init in progress, wait or cancel behavior: await current _pendingInit
    if (_pendingInit != null) {
      try {
        await _pendingInit;
      } catch (_) {}
      // small debounce: if after awaiting we are still not the current url, continue
      if (currentUrl == url && controllerNotifier.value != null) return;
    }

    // dispose existing
    await _disposeController();

    // start init
    _pendingInit = _initializeController(url);
    await _pendingInit;
    _pendingInit = null;
  }

  Future<void> _initializeController(String url) async {
    try {
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(url),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false, // Don't mix with other audio
          allowBackgroundPlayback: false,
        ),
      );

      // Set a timeout for initialization to prevent hanging
      await controller.initialize().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw TimeoutException('Video initialization timeout');
        },
      );

      controller.setLooping(true);
      controller.setVolume(0.0);

      currentUrl = url;
      controllerNotifier.value = controller;
      _initAttempts = 0;

      // Autoplay once initialized
      try {
        await controller.play();
      } catch (e) {
        debugPrint('VideoService: play() failed: $e');
      }
    } catch (e) {
      debugPrint('VideoService init error for $url: $e');
      _initAttempts++;

      await _disposeController();

      // Don't retry endlessly
      if (_initAttempts < _maxRetries) {
        // Exponential backoff
        await Future.delayed(Duration(milliseconds: 500 * _initAttempts));
      }
    }
  }

  Future<void> _disposeController() async {
    final c = controllerNotifier.value;
    if (c != null) {
      try {
        if (c.value.isPlaying) {
          await c.pause();
        }
      } catch (_) {}

      try {
        await c.dispose(); // Await disposal
      } catch (_) {}

      // Force clear references
      controllerNotifier.value = null;
      currentUrl = null;

      // Give native side time to cleanup buffers
      await Future.delayed(const Duration(milliseconds: 150));
    }
  }

  /// Stop playback and free the controller
  Future<void> stop() async => _disposeController();

  /// Handle memory warning - immediately dispose controller
  Future<void> handleMemoryWarning() async {
    debugPrint('VideoService: Handling memory warning');
    await stop();
    // Give additional time for native memory cleanup
    await Future.delayed(const Duration(milliseconds: 200));
  }
}