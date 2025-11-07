import 'dart:async';
import 'package:audio_waveforms/audio_waveforms.dart'; // <--- IMPORTED
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:record/record.dart'; // No longer needed
import 'package:assignment_8club/features/host_question/logic/host_question_state.dart';

class HostQuestionCubit extends Cubit<HostQuestionState> {
  // Use the controller from the audio_waveforms package
  final RecorderController recorderController;
  final ImagePicker _imagePicker;

  HostQuestionCubit()
    : recorderController = RecorderController(),
      _imagePicker = ImagePicker(),
      super(const HostQuestionState());

  void descriptionChanged(String description) {
    emit(state.copyWith(description: description));
  }

  Future<void> startAudioRecording() async {
    if (await Permission.microphone.request().isGranted) {
      try {
        final dir = await getApplicationDocumentsDirectory();
        final path = '${dir.path}/host_audio.m4a';

        // Start recording using the new controller
        await recorderController.record(
          path: path,
          androidEncoder: AndroidEncoder.aac,
          iosEncoder: IosEncoder.kAudioFormatMPEG4AAC,
          sampleRate: 44100,
        );

        // The controller handles the timer and status
        emit(state.copyWith(audioStatus: AudioRecordingStatus.recording));
      } catch (e) {
        print('Error starting recording: $e');
      }
    }
    // Handle permission denied
  }

  Future<void> stopAudioRecording() async {
    try {
      // Stop recording but don't set audioPath yet - wait for confirmation
      final path = await recorderController.stop();

      emit(
        state.copyWith(
          audioStatus: AudioRecordingStatus.done,
          tempAudioPath: path,
        ),
      );
    } catch (e) {
      print('Error stopping recording: $e');
    }
  }

  void confirmAudioRecording() {
    // Move tempAudioPath to audioPath when user confirms
    if (state.tempAudioPath != null) {
      emit(
        state.copyWith(
          audioPath: state.tempAudioPath,
          tempAudioPath: null,
          clearTempAudio: true,
        ),
      );
    }
  }

  void cancelAudioRecording() {
    recorderController.stop(); // Stop and discard
    emit(
      state.copyWith(
        audioStatus: AudioRecordingStatus.idle,
        audioDuration: Duration.zero,
        clearTempAudio: true,
      ),
    );
  }

  void deleteAudio() {
    // File(state.audioPath!).delete(); // You'd do this in production
    emit(
      state.copyWith(
        clearAudio: true,
        audioStatus: AudioRecordingStatus.idle,
        audioDuration: Duration.zero,
      ),
    );
  }

  Future<void> recordVideo() async {
    if (await Permission.camera.request().isGranted &&
        await Permission.microphone.request().isGranted) {
      try {
        // Set video recording state to true when starting
        emit(state.copyWith(isVideoRecording: true));

        final XFile? video = await _imagePicker.pickVideo(
          source: ImageSource.camera,
        );

        // Clear video recording state when done
        if (video != null) {
          emit(state.copyWith(videoPath: video.path, isVideoRecording: false));
        } else {
          emit(state.copyWith(isVideoRecording: false));
        }
      } catch (e) {
        print('Error recording video: $e');
        emit(state.copyWith(isVideoRecording: false));
      }
    } else {
      emit(state.copyWith(isVideoRecording: false));
    }
    // Handle permissions denied
  }

  void deleteVideo() {
    // File(state.videoPath!).delete(); // You'd do this in production
    emit(state.copyWith(clearVideo: true));
  }

  // The timer is now handled by the recorderController's onCurrentDuration stream
  // We no longer need _startTimer()

  @override
  Future<void> close() {
    recorderController.dispose();
    return super.close();
  }
}
