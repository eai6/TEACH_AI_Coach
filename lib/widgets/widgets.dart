import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

// ========== Stats Row ==========
class StatsRow extends StatelessWidget {
  final int lessons;
  final int goalsAchieved;
  final int progress;
  
  const StatsRow({
    super.key,
    required this.lessons,
    required this.goalsAchieved,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(child: _StatItem(value: lessons.toString(), label: 'Lessons')),
          Expanded(child: _StatItem(value: goalsAchieved.toString(), label: 'Goals Met')),
          Expanded(child: _StatItem(value: '$progress%', label: 'Progress')),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.primary)),
        const SizedBox(height: 2),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

// ========== Streak Card ==========
class StreakCard extends StatelessWidget {
  final int streak;
  const StreakCard({super.key, required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 48)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$streak Day Streak!', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white)),
              Text('Keep it going!', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9))),
            ],
          ),
        ],
      ),
    );
  }
}

// ========== Goal Card ==========
class GoalCard extends StatelessWidget {
  final TeachingGoal goal;
  const GoalCard({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('🎯 Your Current Goal', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)),
              Text('Edit →', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          Text(goal.targetDescription, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.gray900)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: AppColors.growth, borderRadius: BorderRadius.circular(4)),
                  child: const Text('WHEN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
                const SizedBox(width: 6),
                Expanded(child: Text(goal.whenTrigger, style: const TextStyle(fontSize: 13, color: AppColors.gray600))),
                const Text('→', style: TextStyle(fontSize: 14, color: AppColors.gray400)),
                const SizedBox(width: 6),
                Expanded(child: Text(goal.willAction, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.gray800))),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(value: goal.progress, backgroundColor: AppColors.gray200, valueColor: const AlwaysStoppedAnimation(AppColors.strength), minHeight: 6),
                ),
              ),
              const SizedBox(width: 10),
              Text('${goal.currentValue}/${goal.targetValue} in last lesson', style: const TextStyle(fontSize: 12, color: AppColors.gray500)),
            ],
          ),
        ],
      ),
    );
  }
}

// ========== Goal Prompt Card ==========
class GoalPromptCard extends StatelessWidget {
  const GoalPromptCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.growth, width: 2),
      ),
      child: Row(
        children: [
          const Text('🎯', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Set Your Teaching Goal', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: const Color(0xFF92400E))),
                const SizedBox(height: 2),
                Text('Choose one area to focus on improving', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color(0xFFB45309))),
              ],
            ),
          ),
          const Text('→', style: TextStyle(fontSize: 24, color: Color(0xFFB45309))),
        ],
      ),
    );
  }
}

// ========== Strength Card ==========
class StrengthCard extends StatelessWidget {
  final Strength strength;
  const StrengthCard({super.key, required this.strength});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.strengthBg,
        borderRadius: BorderRadius.circular(12),
        border: const Border(left: BorderSide(color: AppColors.strength, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('✓', style: TextStyle(fontSize: 20, color: AppColors.strength)),
              const SizedBox(width: 8),
              Text(strength.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF065F46))),
            ],
          ),
          const SizedBox(height: 8),
          Text(strength.description, style: const TextStyle(fontSize: 14, color: AppColors.gray600)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.6), borderRadius: BorderRadius.circular(8)),
            child: Text('"${strength.evidence}"', style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: AppColors.gray700)),
          ),
        ],
      ),
    );
  }
}

// ========== Growth Card ==========
class GrowthCard extends StatelessWidget {
  final GrowthArea growthArea;
  const GrowthCard({super.key, required this.growthArea});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.growthBg,
        borderRadius: BorderRadius.circular(12),
        border: const Border(left: BorderSide(color: AppColors.growth, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🎯', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(growthArea.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF92400E))),
            ],
          ),
          const SizedBox(height: 8),
          Text(growthArea.description, style: const TextStyle(fontSize: 14, color: AppColors.gray600)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: growthArea.progress, backgroundColor: Colors.white.withOpacity(0.5), valueColor: const AlwaysStoppedAnimation(AppColors.growth), minHeight: 8),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${growthArea.currentValue} students', style: const TextStyle(fontSize: 12, color: Color(0xFF92400E))),
              Text('Goal: ${growthArea.targetValue}+', style: const TextStyle(fontSize: 12, color: Color(0xFF92400E))),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.7), borderRadius: BorderRadius.circular(8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('💡 TRY THIS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.growth, letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(growthArea.suggestion, style: const TextStyle(fontSize: 13, color: AppColors.gray700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ========== Record Button ==========
class RecordButton extends StatelessWidget {
  final VoidCallback onTap;
  const RecordButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF3D7A77)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
              child: const Center(child: Text('🎙️', style: TextStyle(fontSize: 28))),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Record a Lesson', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('Get coaching feedback on your teaching', style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.8))),
                ],
              ),
            ),
            Text('→', style: TextStyle(fontSize: 24, color: Colors.white.withOpacity(0.8))),
          ],
        ),
      ),
    );
  }
}
