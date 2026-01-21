import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../providers/app_state.dart';

class GoalDetailsScreen extends StatefulWidget {
  final GoalArea area;
  
  const GoalDetailsScreen({super.key, required this.area});

  @override
  State<GoalDetailsScreen> createState() => _GoalDetailsScreenState();
}

class _GoalDetailsScreenState extends State<GoalDetailsScreen> {
  int _selectedTarget = 10;
  String _selectedWhen = 'I finish explaining a concept';
  String _selectedWill = 'Use think-pair-share';

  final List<Map<String, dynamic>> _targets = [
    {'value': 8, 'label': 'Hear from 8+ students', 'badge': 'Good start'},
    {'value': 10, 'label': 'Hear from 10+ students', 'badge': 'Recommended'},
    {'value': 15, 'label': 'Hear from 15+ students', 'badge': 'Challenge'},
  ];

  final List<String> _whenOptions = [
    'I finish explaining a concept',
    'I see confused faces',
    '10 minutes have passed',
    'I ask a question to the class',
  ];

  final List<String> _willOptions = [
    'Use think-pair-share',
    'Call on a student who hasn\'t spoken',
    'Ask students to show thumbs up/down',
    'Have students write on mini whiteboards',
  ];

  void _saveGoal() {
    final goal = TeachingGoal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      areaId: widget.area.id,
      areaName: widget.area.name,
      areaIcon: widget.area.icon,
      targetDescription: 'Hear from $_selectedTarget+ students during discussions',
      targetValue: _selectedTarget,
      currentValue: 0,
      whenTrigger: _selectedWhen,
      willAction: _selectedWill,
      strategies: [
        'Use a timer every 10 minutes',
        'Name sticks for random calling',
        'Think-pair-share before answers',
        'Mini whiteboard responses',
      ],
    );
    
    context.read<AppState>().setGoal(goal);
    Navigator.of(context).popUntil((route) => route.isFirst);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Text('🎯'),
            const SizedBox(width: 8),
            const Expanded(child: Text('Goal set! Good luck with your next lesson.')),
          ],
        ),
        backgroundColor: AppColors.strength,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      appBar: AppBar(
        title: const Text('Set Your Target'),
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Area Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(widget.area.icon, style: const TextStyle(fontSize: 18)),
                        const SizedBox(width: 8),
                        Text(widget.area.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Target Selection
                  Text('Set your target', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  
                  ...List.generate(_targets.length, (index) {
                    final target = _targets[index];
                    final isSelected = _selectedTarget == target['value'];
                    
                    return GestureDetector(
                      onTap: () => setState(() => _selectedTarget = target['value']),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.gray200,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Radio<int>(
                              value: target['value'],
                              groupValue: _selectedTarget,
                              onChanged: (value) => setState(() => _selectedTarget = value!),
                              activeColor: AppColors.primary,
                            ),
                            Expanded(
                              child: Text(
                                target['label'],
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected ? AppColors.primary : AppColors.gray700,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: index == 1 ? AppColors.strength.withOpacity(0.2) : AppColors.gray100,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                target['badge'],
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: index == 1 ? AppColors.strength : AppColors.gray500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  
                  const SizedBox(height: 28),
                  
                  // Implementation Intention
                  Text('Create your plan', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    'Research shows that "when-then" plans double your chances of success.',
                    style: TextStyle(fontSize: 14, color: AppColors.gray500),
                  ),
                  const SizedBox(height: 20),
                  
                  // WHEN dropdown
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.growthBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.growth.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.growth,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text('WHEN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedWhen,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          items: _whenOptions.map((option) => DropdownMenuItem(value: option, child: Text(option, style: const TextStyle(fontSize: 14)))).toList(),
                          onChanged: (value) => setState(() => _selectedWhen = value!),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text('I WILL', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedWill,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                          ),
                          items: _willOptions.map((option) => DropdownMenuItem(value: option, child: Text(option, style: const TextStyle(fontSize: 14)))).toList(),
                          onChanged: (value) => setState(() => _selectedWill = value!),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: MediaQuery.of(context).padding.bottom + 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveGoal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Save Goal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
