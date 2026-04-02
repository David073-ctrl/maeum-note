import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'screens/setup_screen.dart';
import 'screens/main_screen.dart';

void main() async {
  // SharedPreferences 등 비동기 초기화를 위한 바인딩 보장
  WidgetsFlutterBinding.ensureInitialized();
  
  // 로컬스토리지에서 API 키 조회 (분기 처리용)
  final apiKey = await StorageService.getApiKey();
  
  runApp(MaeumNoteApp(initialApiKey: apiKey));
}

class MaeumNoteApp extends StatelessWidget {
  final String? initialApiKey;

  const MaeumNoteApp({super.key, this.initialApiKey});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '마음노트',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A90E2)),
        useMaterial3: true,
      ),
      // UC-01: API 키 존재 여부에 따른 초기 화면 분기
      home: (initialApiKey == null || initialApiKey!.isEmpty)
          ? const SetupScreen()
          : const MainScreen(),
    );
  }
}
