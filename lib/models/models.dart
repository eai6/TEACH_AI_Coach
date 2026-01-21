// All Models for Teaching Coach

// ============ USER & TEACHER ============

class Teacher {
  final String id;
  final String name;
  final String email;
  final String? schoolId;
  
  Teacher({
    required this.id,
    required this.name,
    required this.email,
    this.schoolId,
  });
}

// ============ CURRICULUM NAVIGATION ============

class Subject {
  final String id;
  final String name;
  final String icon;
  final int lessonCount;
  
  Subject({
    required this.id,
    required this.name,
    required this.icon,
    required this.lessonCount,
  });
  
  static List<Subject> getZambiaSubjects() {
    return [
      Subject(id: 'math', name: 'Mathematics', icon: '📐', lessonCount: 24),
      Subject(id: 'english', name: 'English', icon: '📚', lessonCount: 28),
      Subject(id: 'science', name: 'Combined Science', icon: '🔬', lessonCount: 32),
      Subject(id: 'heritage', name: 'Heritage Studies', icon: '🏛️', lessonCount: 20),
      Subject(id: 'bemba', name: 'Bemba Language', icon: '🗣️', lessonCount: 18),
      Subject(id: 'ict', name: 'Computer Science', icon: '💻', lessonCount: 16),
    ];
  }
}

class SchoolForm {
  final int number;
  final String name;
  final String ageRange;
  final bool isExamYear;
  
  SchoolForm({
    required this.number,
    required this.name,
    required this.ageRange,
    this.isExamYear = false,
  });
  
  static List<SchoolForm> getZambiaForms() {
    return [
      SchoolForm(number: 1, name: 'Form 1', ageRange: 'Ages 12-13'),
      SchoolForm(number: 2, name: 'Form 2', ageRange: 'Ages 13-14'),
      SchoolForm(number: 3, name: 'Form 3', ageRange: 'Ages 14-15'),
      SchoolForm(number: 4, name: 'Form 4', ageRange: 'Ages 15-16', isExamYear: true),
    ];
  }
}

class Topic {
  final String id;
  final int number;
  final String name;
  final int lessonCount;
  final int completedLessons;
  
  Topic({
    required this.id,
    required this.number,
    required this.name,
    required this.lessonCount,
    this.completedLessons = 0,
  });
  
  double get progress => lessonCount > 0 ? completedLessons / lessonCount : 0;
  
  static List<Topic> getMathForm2Topics() {
    return [
      Topic(id: 'sets', number: 1, name: 'Sets and Set Notation', lessonCount: 4, completedLessons: 3),
      Topic(id: 'algebra', number: 2, name: 'Algebraic Expressions', lessonCount: 6, completedLessons: 2),
      Topic(id: 'equations', number: 3, name: 'Linear Equations', lessonCount: 5, completedLessons: 0),
      Topic(id: 'geometry', number: 4, name: 'Geometry & Constructions', lessonCount: 5, completedLessons: 0),
      Topic(id: 'mensuration', number: 5, name: 'Measures & Mensuration', lessonCount: 4, completedLessons: 0),
    ];
  }
}

class Lesson {
  final String id;
  final String number;
  final String name;
  final String duration;
  final bool isRecorded;
  
  Lesson({
    required this.id,
    required this.number,
    required this.name,
    required this.duration,
    this.isRecorded = false,
  });
  
  static List<Lesson> getAlgebraLessons() {
    return [
      Lesson(id: '2.1', number: '2.1', name: 'Introduction to Variables', duration: '40-45 min', isRecorded: true),
      Lesson(id: '2.2', number: '2.2', name: 'Simplifying Expressions', duration: '40-45 min', isRecorded: true),
      Lesson(id: '2.3', number: '2.3', name: 'Expanding Brackets', duration: '40-45 min', isRecorded: false),
      Lesson(id: '2.4', number: '2.4', name: 'Factorising Expressions', duration: '40-45 min', isRecorded: false),
      Lesson(id: '2.5', number: '2.5', name: 'Algebraic Fractions', duration: '40-45 min', isRecorded: false),
      Lesson(id: '2.6', number: '2.6', name: 'Word Problems', duration: '40-45 min', isRecorded: false),
    ];
  }
}

// ============ GOALS ============

class TeachingGoal {
  final String id;
  final String areaId;
  final String areaName;
  final String areaIcon;
  final String targetDescription;
  final int targetValue;
  final int currentValue;
  final String whenTrigger;
  final String willAction;
  final List<String> strategies;
  
  TeachingGoal({
    required this.id,
    required this.areaId,
    required this.areaName,
    required this.areaIcon,
    required this.targetDescription,
    required this.targetValue,
    this.currentValue = 0,
    required this.whenTrigger,
    required this.willAction,
    this.strategies = const [],
  });
  
  double get progress => targetValue > 0 ? currentValue / targetValue : 0;
}

class GoalArea {
  final String id;
  final String name;
  final String description;
  final String icon;
  
  GoalArea({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
  });
  
  static List<GoalArea> getAreas() {
    return [
      GoalArea(id: 'understanding', name: 'Checking Understanding', description: 'Hear from more students, monitor learning', icon: '🔍'),
      GoalArea(id: 'feedback', name: 'Giving Feedback', description: 'Provide specific, helpful comments', icon: '💬'),
      GoalArea(id: 'thinking', name: 'Critical Thinking', description: 'Ask open-ended questions, thinking tasks', icon: '🧠'),
      GoalArea(id: 'environment', name: 'Supportive Environment', description: 'Encouragement, respect, positive language', icon: '🌟'),
      GoalArea(id: 'collaboration', name: 'Student Collaboration', description: 'Peer work, group discussions', icon: '👥'),
    ];
  }
}

// ============ FEEDBACK & PROGRESS ============

class Strength {
  final String title;
  final String description;
  final String evidence;
  
  Strength({required this.title, required this.description, required this.evidence});
}

class GrowthArea {
  final String title;
  final String description;
  final int currentValue;
  final int targetValue;
  final String suggestion;
  
  GrowthArea({
    required this.title,
    required this.description,
    required this.currentValue,
    required this.targetValue,
    required this.suggestion,
  });
  
  double get progress => targetValue > 0 ? currentValue / targetValue : 0;
}

class Achievement {
  final String id;
  final String name;
  final String icon;
  final bool isUnlocked;
  
  Achievement({required this.id, required this.name, required this.icon, this.isUnlocked = false});
  
  static List<Achievement> getAll() {
    return [
      Achievement(id: 'first_lesson', name: 'First Lesson', icon: '🎯', isUnlocked: true),
      Achievement(id: 'streak_5', name: '5-Day Streak', icon: '🔥', isUnlocked: true),
      Achievement(id: 'goal_setter', name: 'Goal Setter', icon: '⭐', isUnlocked: true),
      Achievement(id: 'lessons_10', name: '10 Lessons', icon: '💪', isUnlocked: false),
      Achievement(id: 'topic_master', name: 'Topic Master', icon: '🚀', isUnlocked: false),
      Achievement(id: 'goals_3', name: '3 Goals Met', icon: '🌟', isUnlocked: false),
    ];
  }
}

// ============ CHAT ============

class ChatMessage {
  final String id;
  final String content;
  final bool isCoach;
  final DateTime timestamp;
  
  ChatMessage({required this.id, required this.content, required this.isCoach, required this.timestamp});
}

// ============ LESSON GUIDES ============

class LessonGuide {
  final String id;
  final String subject;
  final String form;
  final String topic;
  final String lessonTitle;
  final String lessonNumber;
  final int durationMinutes;
  final List<String> learningObjectives;
  final List<String> priorKnowledge;
  final List<String> keyVocabulary;
  final List<String> materials;
  final LessonIntroduction introduction;
  final List<LessonActivity> activities;
  final LessonAssessment assessment;
  final LessonClosure closure;
  final List<String> differentiationStrategies;
  final List<String> commonMisconceptions;
  final String homeworkAssignment;
  final String teacherReflectionPrompt;
  final DateTime generatedAt;

  LessonGuide({
    required this.id, required this.subject, required this.form, required this.topic,
    required this.lessonTitle, required this.lessonNumber, required this.durationMinutes,
    required this.learningObjectives, required this.priorKnowledge, required this.keyVocabulary,
    required this.materials, required this.introduction, required this.activities,
    required this.assessment, required this.closure, required this.differentiationStrategies,
    required this.commonMisconceptions, required this.homeworkAssignment,
    required this.teacherReflectionPrompt, required this.generatedAt,
  });

  int get totalActivityMinutes {
    int total = introduction.durationMinutes + closure.durationMinutes;
    for (var activity in activities) { total += activity.durationMinutes; }
    return total;
  }
}

class LessonIntroduction {
  final int durationMinutes;
  final String hook;
  final String priorKnowledgeActivation;
  final String objectiveStatement;
  final List<String> teacherActions;

  LessonIntroduction({
    required this.durationMinutes, required this.hook, required this.priorKnowledgeActivation,
    required this.objectiveStatement, required this.teacherActions,
  });
}

class LessonActivity {
  final String name;
  final String phase;
  final int durationMinutes;
  final String description;
  final List<String> teacherActions;
  final List<String> studentActions;
  final String grouping;
  final List<String> checkForUnderstanding;
  final String teachBehaviorFocus;

  LessonActivity({
    required this.name, required this.phase, required this.durationMinutes, required this.description,
    required this.teacherActions, required this.studentActions, required this.grouping,
    required this.checkForUnderstanding, required this.teachBehaviorFocus,
  });
}

class LessonAssessment {
  final String formativeStrategy;
  final List<String> keyQuestions;
  final String exitTicket;
  final List<String> successCriteria;

  LessonAssessment({
    required this.formativeStrategy, required this.keyQuestions,
    required this.exitTicket, required this.successCriteria,
  });
}

class LessonClosure {
  final int durationMinutes;
  final String summary;
  final String studentReflection;
  final String previewNextLesson;
  final List<String> teacherActions;

  LessonClosure({
    required this.durationMinutes, required this.summary, required this.studentReflection,
    required this.previewNextLesson, required this.teacherActions,
  });
}

// ============ CURRICULUM DATABASE ============

class CurriculumLesson {
  final String id;
  final String number;
  final String name;
  final String subject;
  final String form;
  final String topic;
  final int durationMinutes;
  final List<String> objectives;
  final List<String> keyVocabulary;
  final List<String> prerequisites;
  final List<String> commonMisconceptions;
  final bool hasGuide;

  CurriculumLesson({
    required this.id, required this.number, required this.name, required this.subject,
    required this.form, required this.topic, required this.durationMinutes,
    required this.objectives, required this.keyVocabulary, required this.prerequisites,
    required this.commonMisconceptions, this.hasGuide = false,
  });

  static List<CurriculumLesson> getMathForm2AlgebraLessons() {
    return [
      CurriculumLesson(
        id: 'math-f2-alg-2.1', number: '2.1', name: 'Introduction to Variables',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 40,
        objectives: ['Define what a variable represents in algebra', 'Identify variables, constants, and coefficients in expressions', 'Write simple algebraic expressions from word descriptions'],
        keyVocabulary: ['variable', 'constant', 'coefficient', 'term', 'expression', 'algebraic'],
        prerequisites: ['Basic arithmetic operations', 'Understanding of number patterns'],
        commonMisconceptions: ['Variables must always be x or y', 'A letter always represents the same number', 'The letter is an abbreviation for a word'],
      ),
      CurriculumLesson(
        id: 'math-f2-alg-2.2', number: '2.2', name: 'Simplifying Expressions',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 40,
        objectives: ['Identify like terms in algebraic expressions', 'Combine like terms to simplify expressions', 'Apply the commutative and associative properties'],
        keyVocabulary: ['like terms', 'unlike terms', 'simplify', 'combine', 'coefficient'],
        prerequisites: ['Understanding of variables and constants', 'Addition and subtraction of integers'],
        commonMisconceptions: ['Adding unlike terms (2x + 3y = 5xy)', 'Ignoring coefficients when combining terms', 'Confusing x and x² as like terms'],
      ),
      CurriculumLesson(
        id: 'math-f2-alg-2.3', number: '2.3', name: 'Expanding Brackets',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 45,
        objectives: ['Apply the distributive property to expand single brackets', 'Expand expressions with negative coefficients', 'Simplify expressions after expanding brackets'],
        keyVocabulary: ['expand', 'distributive property', 'brackets', 'multiply', 'distribute'],
        prerequisites: ['Simplifying expressions', 'Multiplication of integers including negatives'],
        commonMisconceptions: ['Only multiplying the first term: 2(x + 3) = 2x + 3', 'Forgetting to change signs with negative multiplier', 'Not simplifying after expanding'],
      ),
      CurriculumLesson(
        id: 'math-f2-alg-2.4', number: '2.4', name: 'Factorising Expressions',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 45,
        objectives: ['Identify the highest common factor (HCF) of algebraic terms', 'Factorise expressions by taking out the HCF', 'Verify factorisation by expanding'],
        keyVocabulary: ['factorise', 'factor', 'HCF', 'highest common factor', 'common factor'],
        prerequisites: ['Expanding brackets', 'Finding HCF of numbers'],
        commonMisconceptions: ['Not taking out the highest common factor', 'Forgetting to include all terms inside the bracket', 'Confusing factorising with expanding'],
      ),
      CurriculumLesson(
        id: 'math-f2-alg-2.5', number: '2.5', name: 'Algebraic Fractions',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 45,
        objectives: ['Simplify algebraic fractions by cancelling common factors', 'Add and subtract algebraic fractions with common denominators', 'Multiply simple algebraic fractions'],
        keyVocabulary: ['algebraic fraction', 'numerator', 'denominator', 'cancel', 'common factor'],
        prerequisites: ['Factorising expressions', 'Operations with numerical fractions'],
        commonMisconceptions: ['Cancelling terms instead of factors', 'Adding numerators and denominators separately', 'Forgetting to factorise before simplifying'],
      ),
      CurriculumLesson(
        id: 'math-f2-alg-2.6', number: '2.6', name: 'Word Problems with Expressions',
        subject: 'Mathematics', form: 'Form 2', topic: 'Algebraic Expressions', durationMinutes: 40,
        objectives: ['Translate word problems into algebraic expressions', 'Identify mathematical operations from key words', 'Solve real-world problems using algebraic expressions'],
        keyVocabulary: ['translate', 'represent', 'unknown', 'sum', 'difference', 'product'],
        prerequisites: ['All previous algebraic expression skills', 'Reading comprehension'],
        commonMisconceptions: ['Using wrong operation for key words', 'Difficulty identifying what the variable represents', 'Not checking if the answer makes sense'],
      ),
    ];
  }

  static List<CurriculumLesson> getMathForm2EquationLessons() {
    return [
      CurriculumLesson(
        id: 'math-f2-eq-3.1', number: '3.1', name: 'Introduction to Equations',
        subject: 'Mathematics', form: 'Form 2', topic: 'Linear Equations', durationMinutes: 40,
        objectives: ['Distinguish between expressions and equations', 'Understand what it means to solve an equation', 'Use inverse operations to solve one-step equations'],
        keyVocabulary: ['equation', 'solution', 'solve', 'inverse operation', 'balance'],
        prerequisites: ['Simplifying expressions', 'Understanding of equality'],
        commonMisconceptions: ['Confusing equations with expressions', 'Thinking the answer is always a whole number', 'Not checking the solution'],
      ),
      CurriculumLesson(
        id: 'math-f2-eq-3.2', number: '3.2', name: 'Solving Two-Step Equations',
        subject: 'Mathematics', form: 'Form 2', topic: 'Linear Equations', durationMinutes: 40,
        objectives: ['Solve equations requiring two inverse operations', 'Apply the correct order of inverse operations', 'Check solutions by substitution'],
        keyVocabulary: ['two-step equation', 'inverse', 'isolate', 'substitute'],
        prerequisites: ['Solving one-step equations', 'Order of operations'],
        commonMisconceptions: ['Applying operations in the wrong order', 'Forgetting to perform the same operation on both sides', 'Sign errors when moving terms'],
      ),
    ];
  }

  static List<CurriculumLesson> getLessons(String subject, String form, String topic) {
    if (subject == 'Mathematics' && form == 'Form 2') {
      if (topic == 'Algebraic Expressions') return getMathForm2AlgebraLessons();
      if (topic == 'Linear Equations') return getMathForm2EquationLessons();
    }
    return [];
  }
}

// ============ LESSON GUIDE GENERATOR ============

class LessonGuideGenerator {
  static LessonGuide generateGuide(CurriculumLesson curriculum) {
    return LessonGuide(
      id: 'guide-${curriculum.id}-${DateTime.now().millisecondsSinceEpoch}',
      subject: curriculum.subject, form: curriculum.form, topic: curriculum.topic,
      lessonTitle: curriculum.name, lessonNumber: curriculum.number,
      durationMinutes: curriculum.durationMinutes,
      learningObjectives: curriculum.objectives,
      priorKnowledge: curriculum.prerequisites,
      keyVocabulary: curriculum.keyVocabulary,
      materials: _generateMaterials(curriculum),
      introduction: _generateIntroduction(curriculum),
      activities: _generateActivities(curriculum),
      assessment: _generateAssessment(curriculum),
      closure: _generateClosure(curriculum),
      differentiationStrategies: _generateDifferentiation(),
      commonMisconceptions: curriculum.commonMisconceptions,
      homeworkAssignment: _generateHomework(curriculum),
      teacherReflectionPrompt: _generateReflectionPrompt(curriculum),
      generatedAt: DateTime.now(),
    );
  }

  static List<String> _generateMaterials(CurriculumLesson curriculum) {
    return [
      'Chalkboard/whiteboard and chalk/markers',
      '${curriculum.subject} ${curriculum.form} Textbook',
      'Student exercise books',
      'Prepared worked examples (3-4 examples)',
      'Mini whiteboards or slates (if available)',
      'Practice worksheet (15-20 problems)',
      'Exit ticket slips',
    ];
  }

  static LessonIntroduction _generateIntroduction(CurriculumLesson curriculum) {
    String hook = 'Present a problem from everyday life that requires today\'s skills.';
    if (curriculum.name.contains('Variable')) {
      hook = '"If I have K50 and spend some money, I have K50 minus something left. How do we write \'something\' in mathematics?"';
    } else if (curriculum.name.contains('Simplif')) {
      hook = 'Write "3 apples + 2 apples + 4 oranges" on the board. "Can we combine all of these? Why or why not?"';
    } else if (curriculum.name.contains('Expand')) {
      hook = '"If 3 students each bring 2 pencils and 1 eraser, what do they have in total?"';
    } else if (curriculum.name.contains('Factoris')) {
      hook = 'Show 6x + 9 and ask: "What is common to both terms? How can we rewrite this?"';
    }

    return LessonIntroduction(
      durationMinutes: 5,
      hook: hook,
      priorKnowledgeActivation: 'Quick review of ${curriculum.prerequisites.first}. Use thumbs up/down to check understanding.',
      objectiveStatement: 'By the end of this lesson, you will be able to: ${curriculum.objectives.first}',
      teacherActions: ['Display hook question', 'Give 1 minute think time', 'Ask 2-3 students to share', 'State learning objective clearly'],
    );
  }

  static List<LessonActivity> _generateActivities(CurriculumLesson curriculum) {
    return [
      LessonActivity(
        name: 'Teacher Demonstration', phase: 'I Do', durationMinutes: 10,
        description: 'Teacher models the skill with 2-3 worked examples, thinking aloud',
        teacherActions: ['Work through Example 1 step-by-step', 'Emphasize key vocabulary: ${curriculum.keyVocabulary.take(3).join(", ")}', 'Highlight common mistakes to avoid'],
        studentActions: ['Watch and listen actively', 'Copy worked examples', 'Respond to checking questions'],
        grouping: 'Whole Class',
        checkForUnderstanding: ['Thumbs up/down', 'Cold call students', 'Choral response'],
        teachBehaviorFocus: 'Lesson Facilitation',
      ),
      LessonActivity(
        name: 'Guided Practice', phase: 'We Do', durationMinutes: 10,
        description: 'Students practice with teacher support and peer collaboration',
        teacherActions: ['Present 3-4 practice problems', 'Circulate and monitor', 'Provide specific feedback', 'Address common errors'],
        studentActions: ['Attempt problems in pairs', 'Show work on mini whiteboards', 'Explain reasoning to partner'],
        grouping: 'Pairs',
        checkForUnderstanding: ['Mini whiteboards', 'Partner explanations', 'Targeted questions'],
        teachBehaviorFocus: 'Checking Understanding',
      ),
      LessonActivity(
        name: 'Independent Practice', phase: 'You Do', durationMinutes: 10,
        description: 'Students work independently to demonstrate mastery',
        teacherActions: ['Assign 5-6 problems', 'Support struggling students', 'Provide extension problems'],
        studentActions: ['Work independently', 'Show all working', 'Self-check answers'],
        grouping: 'Individual',
        checkForUnderstanding: ['Review student solutions on board', 'Self-assessment 1-5', 'Identify students for follow-up'],
        teachBehaviorFocus: 'Feedback',
      ),
    ];
  }

  static LessonAssessment _generateAssessment(CurriculumLesson curriculum) {
    return LessonAssessment(
      formativeStrategy: 'Mini whiteboards, circulation monitoring, and exit ticket',
      keyQuestions: [
        'What is the first step when ${curriculum.name.toLowerCase()}?',
        'How do you know your answer is correct?',
        'What mistake would be easy to make?',
        'Can you explain this to someone who was absent?',
      ],
      exitTicket: 'Solve this problem and explain your method in one sentence.',
      successCriteria: curriculum.objectives.map((obj) => 'Student can ${obj.toLowerCase()}').toList(),
    );
  }

  static LessonClosure _generateClosure(CurriculumLesson curriculum) {
    return LessonClosure(
      durationMinutes: 5,
      summary: 'Today we learned about ${curriculum.name}. Key points: ${curriculum.objectives.take(2).join("; ")}.',
      studentReflection: 'What was the most challenging part? What helped you understand it?',
      previewNextLesson: 'Tomorrow we will build on this with more complex problems.',
      teacherActions: ['Ask students to summarize', 'Address remaining questions', 'Distribute exit tickets', 'Assign homework'],
    );
  }

  static List<String> _generateDifferentiation() {
    return [
      'Support: Provide partially worked examples; pair with peer tutor; use manipulatives',
      'Extension: Challenge problems; create own problems; explain to peers',
      'ELL Support: Pre-teach vocabulary with visuals; provide word bank',
    ];
  }

  static String _generateHomework(CurriculumLesson curriculum) {
    return 'Complete textbook problems on ${curriculum.name}. Show all working. Circle difficult problems.';
  }

  static String _generateReflectionPrompt(CurriculumLesson curriculum) {
    return 'Reflect on: Which objective was easiest? Did misconceptions appear? Who needs follow-up support?';
  }
}
