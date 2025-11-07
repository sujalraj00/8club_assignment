import 'package:equatable/equatable.dart';

abstract class ExperienceEvent extends Equatable {
  const ExperienceEvent();
  @override
  List<Object> get props => [];
}

class ExperienceFetched extends ExperienceEvent {}

class ExperienceToggled extends ExperienceEvent {
  final int experienceId;
  const ExperienceToggled({required this.experienceId});
  @override
  List<Object> get props => [experienceId];
}

class ExperienceDescriptionChanged extends ExperienceEvent {
  final String description;
  const ExperienceDescriptionChanged({required this.description});
  @override
  List<Object> get props => [description];
}

class ExperienceSubmitted extends ExperienceEvent {}
