import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'main_screen.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _apiKeyController = TextEditingController();
  String? _errorMessage;

  void _saveApiKey() async {
    final key = _apiKeyController.text.trim();
    if (key.isEmpty) return;

    // UC-01: API 키 유효성 검증
    if (!key.startsWith('sk-ant-')) {
      setState(() {
        _errorMessage = '올바른 Anthropic API 키 형식이 아닙니다. (sk-ant-...)';
      });
      return;
    }

    setState(() {
      _errorMessage = null;
    });

    await StorageService.saveApiKey(key);
    
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('마음노트'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '환영합니다 🌱',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              '프라이버시 보호를 위해 서버 전송 없이\n기기 내부에서 직접 AI 분석을 수행합니다.\nAnthropic API 키를 입력해 주세요.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _apiKeyController,
              decoration: InputDecoration(
                labelText: 'API 키 (sk-ant-...)',
                errorText: _errorMessage,
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              onSubmitted: (_) => _saveApiKey(),
              onChanged: (val) {
                if (_errorMessage != null) {
                  setState(() => _errorMessage = null);
                }
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveApiKey,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF4A90E2), // 마음노트 브랜딩 1안 (파스텔 블루)
                foregroundColor: Colors.white,
              ),
              child: const Text('시작하기', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
