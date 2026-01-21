# Lesson Guide Generation System - Installation Instructions

This update adds an AI-powered Lesson Guide Generation system connected to the Zambia curriculum.

## Features

- **Curriculum Navigation**: Browse by Subject → Form → Topic → Lesson
- **AI-Generated Lesson Guides** including:
  - Learning objectives aligned to curriculum
  - Key vocabulary
  - Materials list
  - Introduction with hook and prior knowledge activation
  - I Do / We Do / You Do activities with teacher & student actions
  - Check for understanding prompts
  - Formative assessment strategies
  - Key questions to ask
  - Exit ticket
  - Closure activities
  - Common misconceptions to watch for
  - Differentiation strategies
  - Homework assignment
  - Teacher reflection prompt
- **TEACH Framework Integration**: Each activity links to TEACH behaviors

## Installation

### Step 1: Copy the new files

Copy these files to your Flutter project:

```
lib/
├── models/
│   └── lesson_guide_models.dart    ← NEW FILE
├── screens/
│   ├── main_shell.dart             ← REPLACE existing
│   └── lesson_guides/              ← NEW FOLDER
│       ├── lesson_guide_screen.dart
│       └── lesson_guide_detail_screen.dart
├── theme/
│   └── app_theme.dart              ← REPLACE existing
test/
└── widget_test.dart                ← REPLACE existing
```

### Step 2: Create the lesson_guides folder

```bash
mkdir -p lib/screens/lesson_guides
```

### Step 3: Copy the files

```bash
# Copy new model
cp lesson_guide_models.dart lib/models/

# Copy lesson guide screens to new folder
cp lesson_guide_screen.dart lib/screens/lesson_guides/
cp lesson_guide_detail_screen.dart lib/screens/lesson_guides/

# Replace main_shell with updated 4-tab navigation
cp main_shell.dart lib/screens/

# Replace theme (fixes Flutter API issues)
cp app_theme.dart lib/theme/

# Replace test file
cp widget_test.dart test/
```

### Step 4: Run the app

```bash
flutter pub get
flutter run -d chrome
```

## Navigation

The app now has 4 tabs:
1. **Home** 🏠 - Dashboard with goals, strengths, growth areas
2. **Guides** 📖 - NEW! Lesson guide generation
3. **Coach** 💬 - AI coaching chat
4. **Progress** 📊 - Achievements and curriculum coverage

## Curriculum Data

Currently includes:
- **Mathematics Form 2**
  - Algebraic Expressions (6 lessons)
  - Linear Equations (2 lessons)

The curriculum data is in `lesson_guide_models.dart`. You can extend it by adding more lessons to the `CurriculumLesson` class.

## How It Works

1. Teacher selects Subject → Form → Topic
2. Sees list of lessons with objectives and vocabulary
3. Taps "Generate Lesson Guide"
4. AI generates a complete lesson plan with:
   - Timed activities (Introduction, I Do, We Do, You Do, Closure)
   - Teacher and student actions
   - Check-for-understanding prompts
   - Assessment strategies
   - Differentiation tips
5. Teacher can save or share the guide

## TEACH Framework Integration

Each activity includes a "TEACH Focus" linking to the World Bank TEACH observation framework:
- Lesson Facilitation
- Checking Understanding
- Feedback
- Critical Thinking

This helps teachers connect their lesson planning to the behaviors they're trying to improve.
