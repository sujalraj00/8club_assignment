import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment_8club/features/experience_selection/data/model/experience_model.dart';
import 'package:assignment_8club/features/experience_selection/data/repositories/experience_repository.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_event.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_state.dart';

class ExperienceBloc extends Bloc<ExperienceEvent, ExperienceState> {
  final ExperienceRepository _repository;

  ExperienceBloc({required ExperienceRepository repository})
    : _repository = repository,
      super(const ExperienceState()) {
    on<ExperienceFetched>(_onExperienceFetched);
    on<ExperienceToggled>(_onExperienceToggled);
    on<ExperienceDescriptionChanged>(_onExperienceDescriptionChanged);
    on<ExperienceSubmitted>(_onExperienceSubmitted);
  }

  Future<void> _onExperienceFetched(
    ExperienceFetched event,
    Emitter<ExperienceState> emit,
  ) async {
    emit(state.copyWith(status: ExperienceStatus.loading));
    try {
      final experiences = await _repository.getExperiences();
      emit(
        state.copyWith(
          status: ExperienceStatus.success,
          experiences: experiences,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: ExperienceStatus.failure, error: e.toString()),
      );
    }
  }

  void _onExperienceToggled(
    ExperienceToggled event,
    Emitter<ExperienceState> emit,
  ) {
    final newSelectedIds = Set<int>.from(state.selectedExperienceIds);
    final experiences = List<Experience>.from(state.experiences);

    if (newSelectedIds.contains(event.experienceId)) {
      // Deselecting - remove from selected set
      newSelectedIds.remove(event.experienceId);
    } else {
      // Selecting - add to selected set and move to first position
      newSelectedIds.add(event.experienceId);
      
      // Find and move the selected experience to index 0
      final tappedExperience = experiences.firstWhere(
        (exp) => exp.id == event.experienceId,
        orElse: () => experiences.first, // Fallback if not found
      );
      experiences.remove(tappedExperience);
      experiences.insert(0, tappedExperience);
    }

    emit(
      state.copyWith(
        selectedExperienceIds: newSelectedIds,
        experiences: experiences,
      ),
    );
  }

  void _onExperienceDescriptionChanged(
    ExperienceDescriptionChanged event,
    Emitter<ExperienceState> emit,
  ) {
    emit(state.copyWith(description: event.description));
  }

  void _onExperienceSubmitted(
    ExperienceSubmitted event,
    Emitter<ExperienceState> emit,
  ) {
    // Log the state as requested
    print('--- Experience Selection Submitted ---');
    print('Selected IDs: ${state.selectedExperienceIds}');
    print('Description: ${state.description}');
    print('--------------------------------------');

    // Navigation is handled in the UI layer via BlocListener
  }
}
