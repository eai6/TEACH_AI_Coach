import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../providers/app_state.dart';
import 'recording_screen.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  Lesson? _selectedLesson;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final lessons = Lesson.getAlgebraLessons(); // Using mock data
    
    return Scaffold(
      backgroundColor: AppColors.gray50,
      appBar: AppBar(
        title: const Text('Select Lesson'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: 1.0,
            backgroundColor: AppColors.gray200,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            minHeight: 3,
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Breadcrumb
                  Text(
                    '${appState.selectedSubject?.name ?? ''} › ${appState.selectedForm?.name ?? ''} › ${appState.selectedTopic?.name ?? ''}',
                    style: TextStyle(fontSize: 13, color: AppColors.gray500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  
                  Text('Which lesson?', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 20),
                  
                  Expanded(
                    child: ListView.builder(
                      itemCount: lessons.length,
                      itemBuilder: (context, index) {
                        final lesson = lessons[index];
                        final isSelected = _selectedLesson?.id == lesson.id;
                        final isRecorded = lesson.isRecorded;
                        
                        return GestureDetector(
                          onTap: isRecorded ? null : () => setState(() => _selectedLesson = lesson),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isRecorded
                                  ? AppColors.gray100
                                  : isSelected
                                      ? AppColors.primary.withOpacity(0.1)
                                      : AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isRecorded
                                    ? AppColors.gray200
                                    : isSelected
                                        ? AppColors.primary
                                        : AppColors.gray200,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: isRecorded
                                        ? AppColors.strength
                                        : isSelected
                                            ? AppColors.primary
                                            : AppColors.gray200,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: isRecorded
                                        ? const Icon(Icons.check, color: Colors.white, size: 18)
                                        : Text(
                                            lesson.number,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: isSelected ? Colors.white : AppColors.gray600,
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lesson.name,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: isRecorded ? AppColors.gray500 : AppColors.gray800,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        lesson.duration,
                                        style: TextStyle(fontSize: 13, color: AppColors.gray500),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isRecorded)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.strength.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Recorded',
                                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.strength),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: MediaQuery.of(context).padding.bottom + 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _selectedLesson == null
                    ? null
                    : () {
                        context.read<AppState>().selectLesson(_selectedLesson!);
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RecordingScreen()));
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: AppColors.gray300,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Start Recording', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
