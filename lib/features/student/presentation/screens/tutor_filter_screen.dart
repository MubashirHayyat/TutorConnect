import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/mock_data.dart';

class TutorFilterScreen extends StatefulWidget {
  const TutorFilterScreen({super.key});

  @override
  State<TutorFilterScreen> createState() => _TutorFilterScreenState();
}

class _TutorFilterScreenState extends State<TutorFilterScreen> {
  double _priceRange = 30.0;
  String? _selectedGender;
  String? _selectedSubject;
  final List<String> _selectedCurriculums = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.tutorFilter),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _priceRange = 30.0;
                _selectedGender = null;
                _selectedSubject = null;
                _selectedCurriculums.clear();
              });
            },
            child: const Text(AppStrings.reset),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Price Range
            const Text(
              AppStrings.priceRange,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${_priceRange.toStringAsFixed(0)}/hr',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00A896),
              ),
            ),
            const SizedBox(height: 8),
            Slider(
              value: _priceRange,
              min: 10,
              max: 100,
              divisions: 18,
              label: '\$${_priceRange.toStringAsFixed(0)}/hr',
              onChanged: (value) {
                setState(() {
                  _priceRange = value;
                });
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('\$10/hr', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('\$100/hr', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Gender Filter
            const Text(
              AppStrings.gender,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _FilterChip(
                    label: AppStrings.male,
                    isSelected: _selectedGender == AppStrings.male,
                    onTap: () {
                      setState(() {
                        _selectedGender = _selectedGender == AppStrings.male ? null : AppStrings.male;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _FilterChip(
                    label: AppStrings.female,
                    isSelected: _selectedGender == AppStrings.female,
                    onTap: () {
                      setState(() {
                        _selectedGender = _selectedGender == AppStrings.female ? null : AppStrings.female;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _FilterChip(
                    label: AppStrings.any,
                    isSelected: _selectedGender == null,
                    onTap: () {
                      setState(() {
                        _selectedGender = null;
                      });
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Subject Dropdown
            const Text(
              AppStrings.subject,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedSubject,
              decoration: const InputDecoration(
                hintText: AppStrings.selectSubject,
                border: OutlineInputBorder(),
              ),
              items: MockData.subjects.map((subject) {
                return DropdownMenuItem(
                  value: subject,
                  child: Text(subject),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedSubject = value;
                });
              },
            ),
            
            const SizedBox(height: 32),
            
            // Curriculum Multi-select
            const Text(
              AppStrings.curriculum,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: MockData.curriculums.map((curriculum) {
                final isSelected = _selectedCurriculums.contains(curriculum);
                return FilterChip(
                  label: Text(curriculum),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedCurriculums.add(curriculum);
                      } else {
                        _selectedCurriculums.remove(curriculum);
                      }
                    });
                  },
                  selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
                  checkmarkColor: Theme.of(context).primaryColor,
                );
              }).toList(),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(AppStrings.applyFilters),
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor.withOpacity(0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).primaryColor
                : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}

