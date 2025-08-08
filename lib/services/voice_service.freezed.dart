// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:speech_to_text/speech_to_text.dart';

// class VoiceService {
//   final FlutterTts _flutterTts = FlutterTts();
//   final SpeechToText _speechToText = SpeechToText();

//   bool _isListening = false;
//   bool get isListening => _isListening;

//   /// Initializes the speech-to-text service.
//   /// Must be called before listening.
//   Future<void> init() async {
//     await _speechToText.initialize(
//       onError: (error) => print('Speech-to-text error: $error'),
//       onStatus: (status) => print('Speech-to-text status: $status'),
//     );
//   }

//   /// Speaks the given text using the text-to-speech engine.
//   Future<void> speak(String text) async {
//     await _flutterTts.setLanguage("en-US");
//     await _flutterTts.setPitch(1.0);
//     await _flutterTts.setSpeechRate(0.5);
//     await _flutterTts.speak(text);
//   }

//   /// Starts listening for voice input.
//   ///
//   /// The [onResult] callback is triggered when speech is recognized.
//   Future<void> listen({required Function(String text) onResult}) async {
//     if (!_isListening && _speechToText.isAvailable) {
//       _isListening = true;
//       _speechToText.listen(
//         onResult: (result) {
//           if (result.finalResult) {
//             onResult(result.recognizedWords);
//             _isListening = false;
//           }
//         },
//         listenFor: const Duration(seconds: 10), // Max listening duration
//         pauseFor: const Duration(seconds: 5),  // Time to wait after speech before finalizing
//       );
//     }
//   }

//   /// Stops the current listening session.
//   void stop() {
//     if (_isListening) {
//       _speechToText.stop();
//       _isListening = false;
//     }
//   }

//   /// Disposes of the resources used by the services.
//   void dispose() {
//     _flutterTts.stop();
//     _speechToText.cancel();
//   }
// }
