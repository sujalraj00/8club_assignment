import 'package:assignment_8club/core/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment_8club/core/theme/app_theme.dart';
import 'package:assignment_8club/features/experience_selection/data/repositories/experience_repository.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_bloc.dart';
import 'package:assignment_8club/features/experience_selection/logic/experience_event.dart';
import 'package:assignment_8club/features/experience_selection/presentation/screens/experience_selection_screen.dart';
import 'package:assignment_8club/features/host_question/logic/host_question_cubit.dart';
import 'package:assignment_8club/features/host_question/presentation/screens/host_question_screen.dart';

void main() {
  final apiService = ApiService();
  final experienceRepository = ExperienceRepository(apiService: apiService);

  runApp(MyApp(experienceRepository: experienceRepository));
}

class MyApp extends StatelessWidget {
  final ExperienceRepository experienceRepository;

  const MyApp({super.key, required this.experienceRepository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ExperienceBloc(repository: experienceRepository)
                ..add(ExperienceFetched()),
        ),
        BlocProvider(create: (context) => HostQuestionCubit()),
      ],
      child: MaterialApp(
        title: 'Hotspot Onboarding',
        theme: AppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const ExperienceSelectionScreen(),
        routes: {
          HostQuestionScreen.routeName: (ctx) => const HostQuestionScreen(),
        },
      ),
    );
  }
}
