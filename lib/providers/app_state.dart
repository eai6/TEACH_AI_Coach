import 'package:flutter/material.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  // User
  Teacher? _currentTeacher;
  Teacher? get currentTeacher => _currentTeacher;
  
  // Stats
  int _lessonsAnalyzed = 12;
  int _goalsAchieved = 3;
  int _streak = 5;
  
  int get lessonsAnalyzed => _lessonsAnalyzed;
  int get goalsAchieved => _goalsAchieved;
  int get streak => _streak;
  
  // Current recording session
  Subject? _selectedSubject;
  SchoolForm? _selectedForm;
  Topic? _selectedTopic;
  Lesson? _selectedLesson;
  
  Subject? get selectedSubject => _selectedSubject;
  SchoolForm? get selectedForm => _selectedForm;
  Topic? get selectedTopic => _selectedTopic;
  Lesson? get selectedLesson => _selectedLesson;
  
  // Goal
  TeachingGoal? _currentGoal;
  TeachingGoal? get currentGoal => _currentGoal;
  
  bool get hasGoal => _currentGoal != null;
  
  // Strengths and Growth Areas
  List<Strength> get strengths => [
    Strength(
      title: 'Positive Environment',
      description: 'You consistently encourage your students',
      evidence: '7 encouraging phrases in your last lesson!',
    ),
  ];
  
  List<GrowthArea> get growthAreas => [
    GrowthArea(
      title: 'Checking Understanding',
      description: 'Hear from more students during lessons',
      currentValue: 6,
      targetValue: 10,
      suggestion: 'Use think-pair-share before calling on students',
    ),
  ];
  
  // Chat messages
  List<ChatMessage> _chatMessages = [];
  List<ChatMessage> get chatMessages => _chatMessages;
  
  AppState() {
    _initializeMockData();
  }
  
  void _initializeMockData() {
    _currentTeacher = Teacher(
      id: '1',
      name: 'Amara',
      email: 'amara@school.zm',
    );
    
    _currentGoal = TeachingGoal(
      id: '1',
      areaId: 'understanding',
      areaName: 'Checking Understanding',
      areaIcon: '🔍',
      targetDescription: 'Hear from 10+ students during discussions',
      targetValue: 10,
      currentValue: 6,
      whenTrigger: 'I finish explaining a concept',
      willAction: 'Use think-pair-share',
      strategies: [
        'Use a timer every 10 minutes',
        'Name sticks for random calling',
        'Think-pair-share before answers',
        'Mini whiteboard responses',
      ],
    );
    
    _chatMessages = [
      ChatMessage(
        id: '1',
        content: 'Hi Amara! 👋 I noticed you recorded your Algebraic Expressions lesson. How do you feel it went?',
        isCoach: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      ChatMessage(
        id: '2',
        content: 'It went okay, but I felt like only a few students really understood expanding brackets.',
        isCoach: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
      ),
      ChatMessage(
        id: '3',
        content: 'That\'s a great observation! What signs did you notice that some students were struggling?',
        isCoach: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      ),
      ChatMessage(
        id: '4',
        content: 'When I asked questions, the same 3 or 4 students kept answering. The others stayed quiet.',
        isCoach: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      ),
      ChatMessage(
        id: '5',
        content: 'That connects to your goal of checking understanding from more students! Would you like to try a "mini whiteboard" strategy next time? Each student writes their answer and holds it up simultaneously.',
        isCoach: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
      ),
    ];
  }
  
  // Recording flow actions
  void selectSubject(Subject subject) {
    _selectedSubject = subject;
    _selectedForm = null;
    _selectedTopic = null;
    _selectedLesson = null;
    notifyListeners();
  }
  
  void selectForm(SchoolForm form) {
    _selectedForm = form;
    _selectedTopic = null;
    _selectedLesson = null;
    notifyListeners();
  }
  
  void selectTopic(Topic topic) {
    _selectedTopic = topic;
    _selectedLesson = null;
    notifyListeners();
  }
  
  void selectLesson(Lesson lesson) {
    _selectedLesson = lesson;
    notifyListeners();
  }
  
  void clearRecordingSelection() {
    _selectedSubject = null;
    _selectedForm = null;
    _selectedTopic = null;
    _selectedLesson = null;
    notifyListeners();
  }
  
  // Goal actions
  void setGoal(TeachingGoal goal) {
    _currentGoal = goal;
    notifyListeners();
  }
  
  void clearGoal() {
    _currentGoal = null;
    notifyListeners();
  }
  
  // Chat actions
  void addChatMessage(String content, {bool isCoach = false}) {
    _chatMessages.add(ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      isCoach: isCoach,
      timestamp: DateTime.now(),
    ));
    notifyListeners();
  }
}
