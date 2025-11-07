import 'package:equatable/equatable.dart';
import 'package:assignment_8club/features/experience_selection/data/model/experience_model.dart';

enum ExperienceStatus { initial, loading, success, failure }

class ExperienceState extends Equatable {
  final ExperienceStatus status;
  final List<Experience> experiences;
  final Set<int> selectedExperienceIds;
  final String description;
  final String? error;

  const ExperienceState({
    this.status = ExperienceStatus.initial,
    this.experiences = const <Experience>[],
    this.selectedExperienceIds = const <int>{},
    this.description = '',
    this.error,
  });

  ExperienceState copyWith({
    ExperienceStatus? status,
    List<Experience>? experiences,
    Set<int>? selectedExperienceIds,
    String? description,
    String? error,
  }) {
    return ExperienceState(
      status: status ?? this.status,
      experiences: experiences ?? this.experiences,
      selectedExperienceIds:
          selectedExperienceIds ?? this.selectedExperienceIds,
      description: description ?? this.description,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    status,
    experiences,
    selectedExperienceIds,
    description,
    error,
  ];
}
