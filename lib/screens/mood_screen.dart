import 'package:flutter/material.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  int _selectedMood = 3;
  final List<String> _tags = ['업무', '인간관계', '건강', '가족', '휴식', '취미', '돈', '미래'];
  final Set<String> _selectedTags = {};
  final TextEditingController _memoController = TextEditingController();

  void _save() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('오늘의 감정이 기록되었습니다.')),
    );
    setState(() {
      _selectedMood = 3;
      _selectedTags.clear();
      _memoController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '오늘 하루,\n어떤 기분이었나요?',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.3),
          ),
          const SizedBox(height: 32),
          
          // Mood slider / buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final moodScores = [1, 2, 3, 4, 5];
              final score = moodScores[index];
              final emojis = ['😭', '😔', '😐', '🙂', '🥰'];
              final isSelected = _selectedMood == score;
              
              return GestureDetector(
                onTap: () => setState(() => _selectedMood = score),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF4A90E2).withOpacity(0.1) : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? const Color(0xFF4A90E2) : Colors.grey.shade200,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Text(emojis[index], style: const TextStyle(fontSize: 32)),
                ),
              );
            }),
          ),
          const SizedBox(height: 36),

          const Text('관련된 키워드 (선택)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _tags.map((tag) {
              final isSelected = _selectedTags.contains(tag);
              return FilterChip(
                label: Text(tag, style: TextStyle(color: isSelected ? const Color(0xFF2563EB) : Colors.black87)),
                selected: isSelected,
                showCheckmark: false,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedTags.add(tag);
                    } else {
                      _selectedTags.remove(tag);
                    }
                  });
                },
                selectedColor: const Color(0xFFEFF6FF),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: isSelected ? const Color(0xFFBFDBFE) : Colors.grey.shade300),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 36),

          const Text('상세한 메모 (선택)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: TextField(
              controller: _memoController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: '오늘 있었던 일이나 인상깊었던 감정에 대해 자유롭게 기록해보세요.',
                hintStyle: TextStyle(height: 1.5),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 32),
          
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C3E50),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: const Text('기록 저장하기', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}
