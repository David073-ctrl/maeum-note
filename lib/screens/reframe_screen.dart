import 'package:flutter/material.dart';

class ReframeScreen extends StatefulWidget {
  const ReframeScreen({super.key});

  @override
  State<ReframeScreen> createState() => _ReframeScreenState();
}

class _ReframeScreenState extends State<ReframeScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;
  String? _reframedText;

  void _generate() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _isLoading = true;
      _reframedText = null;
    });
    // TODO: Connect to Anthropic API
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _reframedText = "정말 힘드셨겠어요. 하지만 이 경험을 통해 당신은 더 강해지고, 스스로를 돌아보며 성장할 수 있는 큰 계기를 얻었을지도 모릅니다. 단기적인 실패에 얽매이기보단, 잠시 쉬어가며 마음을 다독이는 시간으로 삼는 건 어떨까요?";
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
            '마음 속 짐을\n내려놓으세요',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.3),
          ),
          const SizedBox(height: 8),
          Text(
            '지금 당신을 가장 신경 쓰이게 하거나 불편하게 만드는 감정과 생각을 있는 그대로 자유롭게 적어주세요.\nAI가 더 따뜻하고 객관적인 시선으로 다시 바라볼 수 있도록 도와드릴게요.',
            style: TextStyle(fontSize: 15, color: Colors.grey.shade600, height: 1.6),
          ),
          const SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade100),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: TextField(
              controller: _controller,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: '예: 회사에서 작은 실수를 했는데 무능한 사람이 된 것 같아 너무 우울하고 나 자신이 원망스럽다...',
                hintStyle: TextStyle(height: 1.5),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(20),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _generate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: _isLoading 
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                      SizedBox(width: 12),
                      Text('마음을 다독이는 중...', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    ],
                  )
                : const Text('따뜻한 시작점으로 바꾸기', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
          if (_reframedText != null) ...[
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: Color(0xFF4A90E2)),
                      SizedBox(width: 8),
                      Text('새로운 관점', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(_reframedText!, style: const TextStyle(fontSize: 16, height: 1.6, color: Color(0xFF1E3A8A))),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }
}
