
import 'package:audioplayers/audioplayers.dart';

/// The `AudioService` class is responsible for playing audio files in the application.
///
/// This class encapsulates the functionality of the `audioplayers` package, providing a simple
/// interface for playing sounds. It manages an instance of `AudioPlayer` to handle the playback.
class AudioService {
  final AudioPlayer _audioPlayer;

  /// Constructs an `AudioService` with a given `AudioPlayer`.
  ///
  /// If no `AudioPlayer` is provided, a new instance is created.
  AudioService({AudioPlayer? audioPlayer}) : _audioPlayer = audioPlayer ?? AudioPlayer();

  /// Plays a sound from the specified asset path.
  ///
  /// The [soundPath] parameter is the path to the audio file in the assets.
  /// This method uses the `play` method of the `AudioPlayer` to play the sound.
  ///
  /// Example:
  /// ```dart
  /// audioService.playSound('sounds/timer_tick.mp3');
  /// ```
  Future<void> playSound(String soundPath) async {
    await _audioPlayer.play(AssetSource(soundPath));
  }

  /// Stops the currently playing sound.
  Future<void> stopSound() async {
    await _audioPlayer.stop();
  }

  /// Disposes of the `AudioPlayer` instance to release resources.
  ///
  /// This should be called when the audio service is no longer needed, such as in the `dispose`
  /// method of a BLoC or a widget.
  void dispose() {
    _audioPlayer.dispose();
  }
}
