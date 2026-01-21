import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import 'lesson_guide_detail_screen.dart';

class LessonGuideScreen extends StatefulWidget {
  const LessonGuideScreen({super.key});

  @override
  State<LessonGuideScreen> createState() => _LessonGuideScreenState();
}

class _LessonGuideScreenState extends State<LessonGuideScreen> {
  String _selectedSubject = 'Mathematics';
  String _selectedForm = 'Form 2';
  String _selectedTopic = 'Algebraic Expressions';
  
  final List<String> _subjects = ['Mathematics', 'English', 'Combined Science', 'Heritage Studies'];
  final List<String> _forms = ['Form 1', 'Form 2', 'Form 3', 'Form 4'];
  final Map<String, List<String>> _topics = {
    'Mathematics': ['Algebraic Expressions', 'Linear Equations', 'Geometry', 'Statistics'],
    'English': ['Reading Comprehension', 'Writing Skills', 'Grammar', 'Literature'],
    'Combined Science': ['Biology', 'Chemistry', 'Physics'],
    'Heritage Studies': ['Zambian History', 'Civics', 'Geography'],
  };

  List<CurriculumLesson> get _currentLessons {
    return CurriculumLesson.getLessons(_selectedSubject, _selectedForm, _selectedTopic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      appBar: AppBar(title: const Text('Lesson Guides'), backgroundColor: AppColors.white, elevation: 0),
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                Row(children: [
                  Expanded(child: _buildDropdown(label: 'Subject', value: _selectedSubject, items: _subjects, onChanged: (v) => setState(() { _selectedSubject = v!; _selectedTopic = _topics[_selectedSubject]!.first; }))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildDropdown(label: 'Form', value: _selectedForm, items: _forms, onChanged: (v) => setState(() => _selectedForm = v!))),
                ]),
                const SizedBox(height: 12),
                _buildDropdown(label: 'Topic', value: _selectedTopic, items: _topics[_selectedSubject] ?? [], onChanged: (v) => setState(() => _selectedTopic = v!), fullWidth: true),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [AppColors.primary.withOpacity(0.1), AppColors.primary.withOpacity(0.05)]), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary.withOpacity(0.2))),
            child: Row(children: [
              Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), borderRadius: BorderRadius.circular(10)), child: const Center(child: Text('✨', style: TextStyle(fontSize: 22)))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AI-Generated Lesson Guides', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.primary)),
                const SizedBox(height: 3),
                Text('Curriculum-aligned plans with activities and strategies', style: TextStyle(fontSize: 12, color: AppColors.gray600)),
              ])),
            ]),
          ),
          Expanded(
            child: _currentLessons.isEmpty
                ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('📚', style: TextStyle(fontSize: 48)), const SizedBox(height: 16), Text('No lessons available', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.gray700)), const SizedBox(height: 8), Text('Select a different subject, form, or topic', style: TextStyle(fontSize: 14, color: AppColors.gray500))]))
                : ListView.builder(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), itemCount: _currentLessons.length, itemBuilder: (context, index) => _LessonCard(lesson: _currentLessons[index], onGenerate: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonGuideDetailScreen(lesson: _currentLessons[index]))))),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDropdown({required String label, required String value, required List<String> items, required ValueChanged<String?> onChanged, bool fullWidth = false}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label.toUpperCase(), style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.gray500, letterSpacing: 0.5)),
      const SizedBox(height: 6),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.gray200)),
        child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: value, isExpanded: true, icon: Icon(Icons.keyboard_arrow_down, color: AppColors.gray500), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray800), items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(), onChanged: onChanged)),
      ),
    ]);
  }
}

class _LessonCard extends StatelessWidget {
  final CurriculumLesson lesson;
  final VoidCallback onGenerate;
  const _LessonCard({required this.lesson, required this.onGenerate});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Center(child: Text(lesson.number, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary)))),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(lesson.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.gray900)),
            const SizedBox(height: 6),
            Row(children: [Icon(Icons.access_time, size: 14, color: AppColors.gray400), const SizedBox(width: 4), Text('${lesson.durationMinutes} min', style: TextStyle(fontSize: 12, color: AppColors.gray500)), const SizedBox(width: 10), Icon(Icons.flag_outlined, size: 14, color: AppColors.gray400), const SizedBox(width: 4), Text('${lesson.objectives.length} objectives', style: TextStyle(fontSize: 12, color: AppColors.gray500))]),
          ])),
        ])),
        Container(margin: const EdgeInsets.fromLTRB(16, 0, 16, 0), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('LEARNING OBJECTIVES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.gray500, letterSpacing: 0.5)),
          const SizedBox(height: 10),
          ...lesson.objectives.take(2).map((obj) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(margin: const EdgeInsets.only(top: 6), width: 5, height: 5, decoration: BoxDecoration(color: AppColors.strength, shape: BoxShape.circle)), const SizedBox(width: 10), Expanded(child: Text(obj, style: TextStyle(fontSize: 13, color: AppColors.gray700, height: 1.4)))]))),
          if (lesson.objectives.length > 2) Text('+${lesson.objectives.length - 2} more', style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w500)),
        ])),
        Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('KEY VOCABULARY', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.gray500, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Wrap(spacing: 6, runSpacing: 6, children: lesson.keyVocabulary.take(4).map((word) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)), child: Text(word, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primary)))).toList()),
        ])),
        Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: onGenerate, icon: const Icon(Icons.auto_awesome, size: 18), label: const Text('Generate Lesson Guide'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))))),
      ]),
    );
  }
}
