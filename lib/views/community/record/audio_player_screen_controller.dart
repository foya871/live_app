import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

class AudioPlayerScreenController extends GetxController {
  AudioPlayer? _currentPlayer;
  RxBool isPlaying = false.obs;
  RxString currentAudioUrl = ''.obs;

  @override
  void onClose() {
    _currentPlayer?.dispose();
    super.onClose();
  }

  void playAudio(String url) async {
    if (_currentPlayer != null && currentAudioUrl.value == url) {
      await _currentPlayer?.pause();
      isPlaying.value = false;
      currentAudioUrl.value = '';
      return;
    }

    // 停止之前的音频
    _currentPlayer?.stop();
    _currentPlayer = AudioPlayer();
    currentAudioUrl.value = url;

    await _currentPlayer?.play(UrlSource(url));
    isPlaying.value = true;

    _currentPlayer?.onPlayerComplete.listen((event) {
      isPlaying.value = false;
      currentAudioUrl.value = '';
    });
  }

  void stopAudio() {
    _currentPlayer?.stop();
    isPlaying.value = false;
    currentAudioUrl.value = '';
  }
}
