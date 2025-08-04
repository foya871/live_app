import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:sound_mode/sound_mode.dart';
import 'package:sound_mode/utils/ringer_mode_statuses.dart';
import 'package:vibration/vibration.dart';
import 'package:vibration/vibration_presets.dart';

import '../../../generate/app_image_path.dart';
import '../../../utils/extension.dart';
import '../../../utils/logger.dart';

class ChatRingtoneAndVibration {
  static bool _inited = false;
  static final _player = AudioPlayer();
  static final _source =
      AssetSource(AppImagePath.sounds__new_message.trimLeading('assets/'));
  static StreamSubscription? _completeSubs;
  static bool _ringing = false;
  static int _needRingCount = 0;

  static Future<void> init() async {
    if (_inited) return;
    _inited = true;
    await _player.setReleaseMode(ReleaseMode.stop);
    await _player.setSource(_source);
    _completeSubs = _player.onPlayerComplete.listen((_) async {
      await _player.stop();
      _needRingCount--;
      if (_needRingCount > 0) {
        try {
          await _resume();
        } catch (e) {
          logger.d('resume error $e');
          await Vibration.cancel();
        }
      } else {
        await Vibration.cancel();
        _ringing = false;
      }
    });
  }

  static void ringNewMessage() {
    if (_ringing) {
      // 在一次响铃中，如果又收到了信息，那么等待本次响铃完成，再响
      // 最多累加3次
      if (_needRingCount >= 3) return;
      _needRingCount++;
      return;
    } else {
      _needRingCount++;
      _triggerRing();
    }
  }

  static Future<void> _triggerRing() async {
    if (_ringing) return;
    _ringing = true;
    await _resume();
  }

  static Future<void> _resume() async {
    double volume = 1;
    bool vibrate = true;
    if (!GetPlatform.isWeb) {
      final status = await SoundMode.ringerModeStatus;
      if (status == RingerModeStatus.vibrate) {
        volume = 0;
      } else if (status == RingerModeStatus.silent) {
        volume = 0;
        vibrate = false;
      }
    }
    await _player.setVolume(volume);
    if (vibrate) {
      await Vibration.vibrate(
        duration: 30 * 1000,
        preset: VibrationPreset.dramaticNotification,
      );
    }
    await _player.resume();
  }

  static void dispose() {
    _completeSubs?.cancel();
    _completeSubs = null;
  }
}

// class ChatRingtoneAndVibration {
//   ChatRingtoneAndVibration._();
//   static final _q = Queue<bool>();
//   static var _canPlayNewRing = true;

//   static final _player = AudioPlayer();
//   static final _source =
//       AssetSource(AppImagePath.sounds__new_message.trimLeading('assets/'));

//   static int? _newMessageDuration;

//   static Future<void> _refreshNewMessageDuration() {
//     _player.play(_source, volume: 0);
//     final completer = Completer();
//     _player.onDurationChanged.listen((e) async {
//       if (_newMessageDuration != null) return;
//       _newMessageDuration = e.inMilliseconds;
//       await _player.release();
//       completer.complete();
//     });
//     return completer.future;
//   }

//   static void _tryNext() async {
//     if (_q.isEmpty) return;
//     if (!_canPlayNewRing) return;
//     _q.removeFirst();
//     _canPlayNewRing = false;
//     try {
//       const atLeast = 500; // 每一次播放至少维持时间(ms)
//       final start = DateTime.now().millisecondsSinceEpoch;
//       await _ringInner();
//       final cost = DateTime.now().millisecondsSinceEpoch - start;
//       if (cost < atLeast) {
//         await Future.delayed(Duration(milliseconds: atLeast - cost));
//       }
//     } finally {
//       _canPlayNewRing = true;
//       _tryNext();
//     }
//   }

//   static Future<void> _ringInner() async {
//     if (_newMessageDuration == null) {
//       await _refreshNewMessageDuration();
//       if (_newMessageDuration == null) {
//         assert(false, 'get ring asset duration fail');
//         return;
//       }
//     }
//     await Vibration.cancel();
//     await _player.release();

//     double volume = 1;
//     bool vibrate = true;
//     if (!GetPlatform.isWeb) {
//       final status = await SoundMode.ringerModeStatus;
//       if (status == RingerModeStatus.vibrate) {
//         volume = 0;
//       } else if (status == RingerModeStatus.silent) {
//         volume = 0;
//         vibrate = false;
//       }
//     }

//     if (vibrate) {
//       Vibration.vibrate(
//         duration: _newMessageDuration!,
//         preset: VibrationPreset.dramaticNotification,
//       );
//     }
//     await _player.play(
//       _source,
//       volume: volume,
//       mode: PlayerMode.lowLatency,
//     );
//     // 这里并不是播放完返回，而是发起播放完成
//   }

//   static void ringNewMessage() {
//     _q.add(true);
//     _tryNext();
//   }
// }
