# Hotspot Host Onboarding Questionnaire For 8Club Assignment

Flutter app for onboarding hotspot hosts. Two-screen flow where hosts select their preferred experience types and answer a question with optional audio/video responses.

## Core Features

### Screen 1: Experience Selection
- Fetches experiences from API and displays them as horizontal scrollable cards
- Tap to select/deselect multiple cards
- Unselected cards show in grayscale, selected ones in full color
- Text field below for additional notes (250 char limit)
- Stores selected IDs and description in state
- Logs everything to console when you hit Next

### Screen 2: Host Question
- Text field for the answer (600 char limit)
- Record audio with live waveform display
- Record video using camera
- Recording buttons disappear once you've captured media
- Can cancel during audio recording
- Delete buttons for both recorded audio and video
- Layout adjusts when keyboard pops up
- Text field shrinks/grows based on what's on screen

## Brownie Points Implemented

### UI
- Handles keyboard visibility properly - everything shifts up smoothly
- App bars have blur effect
- Progress bars show where you are in the flow
- Animations feel smooth, not janky

### State Management
- Used Bloc for state management
  - ExperienceBloc handles the first screen
  - HostQuestionCubit handles the second screen
- Dio for API calls with error handling
- Code organized by features, not by file type

### Animations
- When you select a card on screen 1, it slides to the front
- On screen 2, the Next button expands smoothly when mic/camera buttons disappear

### Extra Stuff
- Audio playback works - can play recorded audio with waveform
- Video playback works - can play recorded videos
- Two-step audio flow: record → see waveform → confirm → then it's available
- Shows recording duration in real-time
- Made a reusable NextButton component
- Pattern background for consistency

## Tech Stack

- **State Management**: flutter_bloc (Bloc pattern)
- **API Calls**: Dio
- **Audio**: audio_waveforms for recording and playback
- **Video**: video_player for playback, image_picker for recording
- **Permissions**: permission_handler
- **Images**: cached_network_image for loading experience images

## Project Structure

Organized by features:
- `core/` - shared services, widgets, theme
- `features/experience_selection/` - first screen (data, logic, UI)
- `features/host_question/` - second screen (logic, UI)

## Setup

1. `flutter pub get`
2. `flutter run`

Code is structured with clear separation between data, business logic, and UI.

## Demo Video - https://drive.google.com/drive/folders/1uz4W6_7w8JIbN1bdcb7h0lLslrL6xotj?usp=sharing
