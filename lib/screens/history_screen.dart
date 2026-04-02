import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(24.0),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 15,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: index % 2 == 0 ? const Color(0xFFEFF6FF) : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      index % 2 == 0 ? '재프레임' : '기분체크',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: index % 2 == 0 ? const Color(0xFF2563EB) : Colors.grey.shade700,
                      ),
                    ),
                  ),
                  Text(
                    '2024년 4월 ${index + 1}일',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (index % 2 == 0) ...[
                const Text('회사에서 실수해서 무능하게 느껴짐...', style: TextStyle(fontSize: 15, color: Colors.black87, fontWeight: FontWeight.w500)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: const Text(
                    '실수 한 번으로 당신의 전체 가치가 결정되지 않아요. 오히려 이를 성장의 발판으로 삼을 수 있습니다.',
                    style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
                  ),
                ),
              ] else ...[
                 Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text('🥰', style: TextStyle(fontSize: 36)),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        '친한 친구와 오랜만에 만나서 맛있는 것도 먹고 스트레스가 싹 풀렸다! 내일도 파이팅.',
                        style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: ['휴식', '인간관계'].map((tag) => Text('#$tag', style: const TextStyle(color: Color(0xFF4A90E2), fontSize: 13, fontWeight: FontWeight.w500))).toList(),
                ),
              ]
            ],
          ),
        );
      },
    );
  }
}
