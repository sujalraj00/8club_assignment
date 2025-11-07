import 'dart:ui';
import 'package:assignment_8club/core/theme/pattern_background.dart';
import 'package:assignment_8club/core/widgets/next_button.dart';
import 'package:assignment_8club/features/experience_selection/presentation/widgets/wavy_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_bloc.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_event.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_state.dart';
import 'package:assignment_8club/features/experience_selection/presentation/widgets/experience_card.dart';
import 'package:assignment_8club/features/host_question/presentation/screens/host_question_screen.dart';

class ExperienceSelectionScreen extends StatefulWidget {
  const ExperienceSelectionScreen({super.key});

  @override
  State<ExperienceSelectionScreen> createState() =>
      _ExperienceSelectionScreenState();
}

class _ExperienceSelectionScreenState extends State<ExperienceSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    // For handling keyboard responsiveness
    final viewInsets = MediaQuery.of(context).viewInsets;
    final keyboardHeight = viewInsets.bottom;
    final isKeyboardVisible = keyboardHeight > 0;
    ScrollController scrollController = ScrollController();

    return BlocListener<ExperienceBloc, ExperienceState>(
      listener: (context, state) {
        if (state.status == ExperienceStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to load experiences: ${state.error}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: PatternBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(56),
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF).withOpacity(0.08),
                  ),
                  child: AppBar(
                    toolbarHeight: 56,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    leading: const BackButton(color: Colors.white),
                    // --- PROGRESS BAR ADDED ---
                    title: const WavyProgressIndicator(
                      progress: 0.5, // 50% for screen 1 of 2
                    ),
                    // --------------------------
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          body: Column(
            children: [
              // SizedBox(height: 80),
              Spacer(),
              Padding(
                // Handle keyboard responsiveness
                padding: EdgeInsets.only(bottom: 0),
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 16.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '01',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w200,
                          color: Color(0xFFFFFFFF).withOpacity(0.24),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'What kind of hotspots do you want to host?',
                        //  style: Theme.of(context).textTheme.headlineMedium,
                        style: TextStyle(
                          fontSize: isKeyboardVisible ? 14 : 24,
                          letterSpacing: isKeyboardVisible ? 0 : -2,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: isKeyboardVisible ? 12 : 24),
                      _buildExperienceList(),
                      SizedBox(height: isKeyboardVisible ? 12 : 24),
                      TextField(
                        decoration: InputDecoration(
                          hintText: isKeyboardVisible
                              ? ''
                              : '/ Describe your perfect hotspot',
                          hintStyle: TextStyle(
                            fontSize: isKeyboardVisible ? 14 : 20,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'SpaceGrotesk',
                            letterSpacing: isKeyboardVisible ? 0 : -1,
                            color: Color(0xFFFFFFFF).withOpacity(0.24),
                          ),
                        ),
                        maxLength: 250,
                        maxLines: isKeyboardVisible ? 3 : 5,

                        onChanged: (value) {
                          context.read<ExperienceBloc>().add(
                            ExperienceDescriptionChanged(description: value),
                          );
                        },
                      ),
                      SizedBox(height: isKeyboardVisible ? 10 : 20),
                      BlocBuilder<ExperienceBloc, ExperienceState>(
                        buildWhen: (prev, curr) =>
                            prev.selectedExperienceIds !=
                            curr.selectedExperienceIds,
                        builder: (context, state) {
                          final hasSelectedCards =
                              state.selectedExperienceIds.isNotEmpty;
                          return NextButton(
                            isEnabled: hasSelectedCards,
                            onPressed: hasSelectedCards
                                ? () {
                                    context.read<ExperienceBloc>().add(
                                      ExperienceSubmitted(),
                                    );
                                    // Navigator.of(context).push(
                                    //   SlideUpPageRoute(
                                    //     child: const HostQuestionScreen(),
                                    //   ),
                                    // );
                                    Navigator.of(
                                      context,
                                    ).pushNamed(HostQuestionScreen.routeName);
                                  }
                                : null,
                          );
                        },
                      ),

                      // child: ElevatedButton(
                      //   onPressed: () {
                      //     // Log the state
                      //     context.read<ExperienceBloc>().add(
                      //       ExperienceSubmitted(),
                      //     );
                      //     // Navigate to the next page
                      //     Navigator.of(
                      //       context,
                      //     ).pushNamed(HostQuestionScreen.routeName);
                      //   },
                      //   // style: ElevatedButton.styleFrom(
                      //   //   backgroundColor: Color(
                      //   //     0xFFFFFFFF,
                      //   //   ).withOpacity(0.12),
                      //   //   shape: RoundedRectangleBorder(
                      //   //     borderRadius: BorderRadius.circular(100),
                      //   //   ),
                      //   // ),
                      //   child: const Row(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     children: [
                      //       Text(
                      //         'Next',
                      //         style: TextStyle(
                      //           fontSize: 16,
                      //           fontFamily: 'SpaceGrotesk',
                      //           fontWeight: FontWeight.w400,
                      //           color: Colors.white,
                      //         ),
                      //       ),
                      //       SizedBox(width: 8),
                      //       Icon(Icons.arrow_forward, size: 16),
                      //     ],
                      //   ),
                      // ),
                      SizedBox(height: isKeyboardVisible ? 20 : 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceList() {
    return BlocBuilder<ExperienceBloc, ExperienceState>(
      // Rebuild only if experiences or selected IDs change
      buildWhen: (prev, curr) =>
          prev.experiences != curr.experiences ||
          prev.selectedExperienceIds != curr.selectedExperienceIds ||
          prev.status != curr.status,
      builder: (context, state) {
        if (state.status == ExperienceStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == ExperienceStatus.failure) {
          return const Center(child: Text('Could not load experiences.'));
        }

        return SizedBox(
          height: 100.1, // Fixed height for the horizontal list
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: state.experiences.length,
            itemBuilder: (context, index) {
              final experience = state.experiences[index];
              final isSelected = state.selectedExperienceIds.contains(
                experience.id,
              );
              return AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                child: ExperienceCard(
                  key: ValueKey(experience.id),
                  experience: experience,
                  isSelected: isSelected,
                  index: index,
                  onTap: () {
                    context.read<ExperienceBloc>().add(
                      ExperienceToggled(experienceId: experience.id),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
