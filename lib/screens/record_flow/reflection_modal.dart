import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ReflectionModal extends StatefulWidget {
  const ReflectionModal({super.key});

  @override
  State<ReflectionModal> createState() => _ReflectionModalState();
}

class _ReflectionModalState extends State<ReflectionModal> {
  final _wellController = TextEditingController();
  final _changeController = TextEditingController();
  String? _triedStrategy;

  @override
  void dispose() {
    _wellController.dispose();
    _changeController.dispose();
    super.dispose();
  }

  void _submitReflection() {
    // In production, save reflection and trigger analysis
    Navigator.of(context).popUntil((route) => route.isFirst);
    
    // Show success snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text('🎉'),
            const SizedBox(width: 8),
            const Expanded(child: Text('Lesson saved! Analysis will be ready soon.')),
          ],
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.gray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Header
              const Text(
                '✨ Quick Reflection',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.gray900),
              ),
              const SizedBox(height: 4),
              Text(
                'Before viewing your analysis, take a moment to reflect.',
                style: TextStyle(fontSize: 14, color: AppColors.gray500),
              ),
              const SizedBox(height: 24),
              
              // Question 1
              const Text(
                'What went well in this lesson?',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.gray800),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _wellController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'e.g., Students were engaged during the group work...',
                  hintStyle: TextStyle(color: AppColors.gray400),
                  filled: true,
                  fillColor: AppColors.gray50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.gray200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.gray200),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Question 2
              const Text(
                'What would you change next time?',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.gray800),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _changeController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'e.g., Give clearer instructions before the activity...',
                  hintStyle: TextStyle(color: AppColors.gray400),
                  filled: true,
                  fillColor: AppColors.gray50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.gray200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppColors.gray200),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // Question 3 - Implementation Intention Check
              const Text(
                'Did you try your implementation intention?',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.gray800),
              ),
              const SizedBox(height: 4),
              Text(
                '"When I finish explaining, I will use think-pair-share"',
                style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: AppColors.gray500),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _StrategyOption(
                    label: 'Yes',
                    icon: '✅',
                    isSelected: _triedStrategy == 'yes',
                    onTap: () => setState(() => _triedStrategy = 'yes'),
                  ),
                  const SizedBox(width: 12),
                  _StrategyOption(
                    label: 'Partially',
                    icon: '🔄',
                    isSelected: _triedStrategy == 'partially',
                    onTap: () => setState(() => _triedStrategy = 'partially'),
                  ),
                  const SizedBox(width: 12),
                  _StrategyOption(
                    label: 'No',
                    icon: '⏭️',
                    isSelected: _triedStrategy == 'no',
                    onTap: () => setState(() => _triedStrategy = 'no'),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              
              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitReflection,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'View Analysis',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StrategyOption extends StatelessWidget {
  final String label;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _StrategyOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.gray50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.gray200,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(icon, style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.gray600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
