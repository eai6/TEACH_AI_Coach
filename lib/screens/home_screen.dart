import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/widgets.dart';
import '../models/models.dart';
import 'record_flow/subject_screen.dart';
import 'goal_flow/set_goal_screen.dart';
import 'action_plan_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${appState.currentTeacher?.name ?? 'Teacher'} 👋',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Let\'s improve your teaching today',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              
              // Stats Row
              StatsRow(
                lessons: appState.lessonsAnalyzed,
                goalsAchieved: appState.goalsAchieved,
                progress: 85,
              ),
              
              // Streak Card
              StreakCard(streak: appState.streak),
              
              // Goal Card or Prompt
              if (appState.hasGoal)
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ActionPlanScreen()),
                  ),
                  child: GoalCard(goal: appState.currentGoal!),
                )
              else
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SetGoalScreen()),
                  ),
                  child: const GoalPromptCard(),
                ),
              
              // Strengths Section
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  '🌟 YOUR STRENGTHS',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              ...appState.strengths.map((s) => StrengthCard(strength: s)),
              
              // Growth Areas Section
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  '💪 GROWTH AREA',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              ...appState.growthAreas.map((g) => GrowthCard(growthArea: g)),
              
              // Record Button
              Padding(
                padding: const EdgeInsets.all(16),
                child: RecordButton(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SubjectScreen()),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
