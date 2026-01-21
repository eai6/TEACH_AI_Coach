import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';

class LessonGuideDetailScreen extends StatefulWidget {
  final CurriculumLesson lesson;
  const LessonGuideDetailScreen({super.key, required this.lesson});

  @override
  State<LessonGuideDetailScreen> createState() => _LessonGuideDetailScreenState();
}

class _LessonGuideDetailScreenState extends State<LessonGuideDetailScreen> {
  LessonGuide? _guide;
  bool _isGenerating = true;

  @override
  void initState() {
    super.initState();
    _generateGuide();
  }

  Future<void> _generateGuide() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    setState(() {
      _guide = LessonGuideGenerator.generateGuide(widget.lesson);
      _isGenerating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isGenerating) {
      return Scaffold(
        backgroundColor: AppColors.gray50,
        appBar: AppBar(title: const Text('Generating...'), backgroundColor: AppColors.white, elevation: 0),
        body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const SizedBox(width: 60, height: 60, child: CircularProgressIndicator(strokeWidth: 3, valueColor: AlwaysStoppedAnimation(AppColors.primary))),
          const SizedBox(height: 24), const Text('✨', style: TextStyle(fontSize: 32)), const SizedBox(height: 12),
          Text('Generating your lesson guide...', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.gray700)),
          const SizedBox(height: 8), Text('Aligned to the Zambia curriculum', style: TextStyle(fontSize: 14, color: AppColors.gray500)),
        ])),
      );
    }

    final guide = _guide!;
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 180, pinned: true, backgroundColor: AppColors.primary, foregroundColor: Colors.white,
          flexibleSpace: FlexibleSpaceBar(background: Container(
            decoration: BoxDecoration(gradient: LinearGradient(colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)])),
            child: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(20, 50, 20, 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(6)), child: Text('${guide.subject} • ${guide.form} • Lesson ${guide.lessonNumber}', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.9)))),
              const SizedBox(height: 10),
              Text(guide.lessonTitle, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
              const SizedBox(height: 8),
              Row(children: [Icon(Icons.access_time, size: 16, color: Colors.white.withOpacity(0.8)), const SizedBox(width: 4), Text('${guide.durationMinutes} min', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9))), const SizedBox(width: 16), Icon(Icons.auto_awesome, size: 16, color: Colors.white.withOpacity(0.8)), const SizedBox(width: 4), Text('AI Generated', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9)))]),
            ]))),
          )),
        ),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _SectionCard(icon: '🎯', title: 'Learning Objectives', child: Column(children: guide.learningObjectives.asMap().entries.map((e) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(width: 24, height: 24, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)), child: Center(child: Text('${e.key + 1}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)))), const SizedBox(width: 12), Expanded(child: Text(e.value, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.4)))]))).toList())),
          _SectionCard(icon: '📝', title: 'Key Vocabulary', child: Wrap(spacing: 8, runSpacing: 8, children: guide.keyVocabulary.map((w) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: AppColors.growth.withOpacity(0.15), borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.growth.withOpacity(0.3))), child: Text(w, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.growth)))).toList())),
          _SectionCard(icon: '📦', title: 'Materials Needed', child: Column(children: guide.materials.map((m) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(children: [Icon(Icons.check_circle_outline, size: 18, color: AppColors.strength), const SizedBox(width: 10), Expanded(child: Text(m, style: const TextStyle(fontSize: 14, color: AppColors.gray700)))]))).toList())),
          _SectionCard(icon: '🚀', title: 'Introduction (${guide.introduction.durationMinutes} min)', color: AppColors.strength.withOpacity(0.05), borderColor: AppColors.strength.withOpacity(0.2), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SubSection(title: 'HOOK', content: guide.introduction.hook),
            _SubSection(title: 'PRIOR KNOWLEDGE', content: guide.introduction.priorKnowledgeActivation),
            _SubSection(title: 'OBJECTIVE', content: guide.introduction.objectiveStatement),
          ])),
          ...guide.activities.map((a) {
            final color = a.phase == 'I Do' ? AppColors.primary : a.phase == 'We Do' ? AppColors.growth : AppColors.strength;
            return _SectionCard(icon: a.phase == 'I Do' ? '👩‍🏫' : a.phase == 'We Do' ? '👥' : '✍️', title: '${a.name} (${a.durationMinutes} min)', subtitle: '${a.phase} • ${a.grouping}', color: color.withOpacity(0.05), borderColor: color.withOpacity(0.2), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(a.description, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.4)),
              const SizedBox(height: 16),
              _ActionList(title: 'TEACHER ACTIONS', items: a.teacherActions, iconColor: color),
              const SizedBox(height: 12),
              _ActionList(title: 'STUDENT ACTIONS', items: a.studentActions, iconColor: AppColors.gray400),
              const SizedBox(height: 12),
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Icon(Icons.help_outline, size: 16, color: color), const SizedBox(width: 6), Text('CHECK FOR UNDERSTANDING', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.5))]),
                const SizedBox(height: 8),
                ...a.checkForUnderstanding.map((c) => Text('• $c', style: TextStyle(fontSize: 13, color: AppColors.gray700, height: 1.4))),
              ])),
              const SizedBox(height: 8),
              Row(children: [Icon(Icons.track_changes, size: 14, color: AppColors.primary), const SizedBox(width: 6), Text('TEACH Focus: ${a.teachBehaviorFocus}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primary))]),
            ]));
          }),
          _SectionCard(icon: '📊', title: 'Assessment', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SubSection(title: 'FORMATIVE STRATEGY', content: guide.assessment.formativeStrategy),
            const SizedBox(height: 12),
            Text('KEY QUESTIONS:', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gray500, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            ...guide.assessment.keyQuestions.map((q) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('❓ '), Expanded(child: Text(q, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.4)))]))),
            const SizedBox(height: 12),
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.primary.withOpacity(0.2))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('📝 EXIT TICKET', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.5)), const SizedBox(height: 6), Text(guide.assessment.exitTicket, style: const TextStyle(fontSize: 13, color: AppColors.gray700, height: 1.4))])),
          ])),
          _SectionCard(icon: '🏁', title: 'Closure (${guide.closure.durationMinutes} min)', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SubSection(title: 'SUMMARY', content: guide.closure.summary),
            _SubSection(title: 'STUDENT REFLECTION', content: guide.closure.studentReflection),
            _SubSection(title: 'PREVIEW', content: guide.closure.previewNextLesson),
          ])),
          _SectionCard(icon: '⚠️', title: 'Common Misconceptions', color: AppColors.growth.withOpacity(0.05), borderColor: AppColors.growth.withOpacity(0.2), child: Column(children: guide.commonMisconceptions.map((m) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.warning_amber_rounded, size: 18, color: AppColors.growth), const SizedBox(width: 10), Expanded(child: Text(m, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.4)))]))).toList())),
          _SectionCard(icon: '🎚️', title: 'Differentiation Strategies', child: Column(children: guide.differentiationStrategies.map((s) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Text('• $s', style: const TextStyle(fontSize: 13, color: AppColors.gray700, height: 1.5)))).toList())),
          _SectionCard(icon: '📚', title: 'Homework Assignment', child: Text(guide.homeworkAssignment, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.5))),
          _SectionCard(icon: '💭', title: 'Teacher Reflection', color: AppColors.primary.withOpacity(0.05), borderColor: AppColors.primary.withOpacity(0.2), child: Text(guide.teacherReflectionPrompt, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.5))),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('✅ Lesson guide saved!'), backgroundColor: AppColors.strength, behavior: SnackBarBehavior.floating)), icon: const Icon(Icons.bookmark_border), label: const Text('Save'), style: OutlinedButton.styleFrom(foregroundColor: AppColors.primary, side: BorderSide(color: AppColors.primary), padding: const EdgeInsets.symmetric(vertical: 14)))),
            const SizedBox(width: 12),
            Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.share), label: const Text('Share'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)))),
          ]),
          const SizedBox(height: 40),
        ]))),
      ]),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String icon; final String title; final String? subtitle; final Widget child; final Color? color; final Color? borderColor;
  const _SectionCard({required this.icon, required this.title, this.subtitle, required this.child, this.color, this.borderColor});
  @override
  Widget build(BuildContext context) {
    return Container(margin: const EdgeInsets.only(bottom: 16), decoration: BoxDecoration(color: color ?? AppColors.white, borderRadius: BorderRadius.circular(16), border: borderColor != null ? Border.all(color: borderColor!) : null, boxShadow: color == null ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))] : null), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 12), child: Row(children: [Text(icon, style: const TextStyle(fontSize: 20)), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.gray900)), if (subtitle != null) Text(subtitle!, style: TextStyle(fontSize: 12, color: AppColors.gray500))]))])),
      Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: child),
    ]));
  }
}

class _SubSection extends StatelessWidget {
  final String title; final String content;
  const _SubSection({required this.title, required this.content});
  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gray500, letterSpacing: 0.5)), const SizedBox(height: 6), Text(content, style: const TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.4))]));
  }
}

class _ActionList extends StatelessWidget {
  final String title; final List<String> items; final Color iconColor;
  const _ActionList({required this.title, required this.items, required this.iconColor});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gray500, letterSpacing: 0.5)), const SizedBox(height: 8), ...items.map((item) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(margin: const EdgeInsets.only(top: 6), width: 6, height: 6, decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle)), const SizedBox(width: 10), Expanded(child: Text(item, style: const TextStyle(fontSize: 13, color: AppColors.gray700, height: 1.4)))])))]);
  }
}
