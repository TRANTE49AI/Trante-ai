import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'config.dart';

void main() => runApp(const TranteApp());

class TranteApp extends StatelessWidget {
  const TranteApp({super.key});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD6B46A);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TRANTE AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090B10),
        colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const StudioHome(),
    );
  }
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});
  @override
  State<StudioHome> createState() => _StudioHomeState();
}

class _StudioHomeState extends State<StudioHome> {
  final prompt = TextEditingController();
  String result = '';
  bool loading = false;

  Future<void> improvePrompt() async {
    if (prompt.text.trim().isEmpty || loading) return;
    setState(() { loading = true; result = ''; });
    try {
      final response = await http.post(
        Uri.parse('${AppConfig.apiBaseUrl}/api/prompt-engineer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'prompt': prompt.text.trim()}),
      );
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode >= 200 && response.statusCode < 300) {
        result = (data['result'] ?? 'لم يصل رد من الخادم.').toString();
      } else {
        result = (data['error'] ?? 'تعذر تنفيذ الطلب.').toString();
      }
    } catch (_) {
      result = 'تعذر الاتصال بالخادم. تأكد من تشغيل Backend وربط عنوانه الصحيح.';
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() { prompt.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD6B46A);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TRANTE AI', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined))],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(colors: [Color(0xFF29231A), Color(0xFF11131A)]),
                border: Border.all(color: gold.withOpacity(.45)),
              ),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('IMAGINE · DESIGN · CREATE', style: TextStyle(color: gold, letterSpacing: 1.2, fontSize: 12)),
                SizedBox(height: 14),
                Text('استوديو الإبداع بالذكاء الاصطناعي', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('حوّل أفكارك إلى محتوى بصري واحترافي.'),
              ]),
            ),
            const SizedBox(height: 22),
            const Text('أدوات الاستوديو', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Wrap(spacing: 10, runSpacing: 10, children: [
              _ToolChip(icon: Icons.auto_awesome, label: 'مهندس البرومبت'),
              _ToolChip(icon: Icons.image_outlined, label: 'توليد الصور (قريباً)'),
              _ToolChip(icon: Icons.workspace_premium_outlined, label: 'تصميم الشعارات'),
              _ToolChip(icon: Icons.palette_outlined, label: 'الهوية البصرية'),
              _ToolChip(icon: Icons.photo_camera_outlined, label: 'تحرير الصور'),
              _ToolChip(icon: Icons.dashboard_customize_outlined, label: 'تصاميم السوشيال'),
            ]),
            const SizedBox(height: 24),
            const Text('مهندس البرومبت الاحترافي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: prompt,
              minLines: 3,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'اكتب فكرتك أو وصف التصميم الذي تريده...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: loading ? null : improvePrompt,
              icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.auto_fix_high),
              label: Text(loading ? 'جارٍ التحسين...' : 'تحسين البرومبت'),
            ),
            if (result.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: const Color(0xFF171A22), borderRadius: BorderRadius.circular(16)),
                child: SelectableText(result),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ToolChip extends StatelessWidget {
  const _ToolChip({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Chip(
    avatar: Icon(icon, size: 18, color: const Color(0xFFD6B46A)),
    label: Text(label),
    side: BorderSide(color: Colors.white.withOpacity(.12)),
    backgroundColor: const Color(0xFF171A22),
  );
}
