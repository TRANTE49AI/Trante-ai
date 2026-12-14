import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'config.dart';

void main() => runApp(const TranteAiApp());

const gold = Color(0xFFD6AE55);
const ink = Color(0xFF090B10);

class TranteAiApp extends StatelessWidget {
  const TranteAiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'TRANTE AI',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: ink,
      colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
      appBarTheme: const AppBarTheme(backgroundColor: ink, foregroundColor: gold),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: const Color(0xFF171A22),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF343946))),
      ),
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TRANTE AI', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2))),
    body: Directionality(textDirection: TextDirection.rtl, child: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(colors: [Color(0xFF282116), Color(0xFF11141C)]),
            border: Border.all(color: gold.withOpacity(.55)),
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('IMAGINE · DESIGN · CREATE', style: TextStyle(color: gold, fontSize: 12, letterSpacing: 1.2)),
            SizedBox(height: 14),
            Text('استوديو الإبداع بالذكاء الاصطناعي', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('حوّل أفكارك إلى أوامر إبداعية احترافية.'),
          ]),
        ),
        const SizedBox(height: 24),
        _ToolCard(icon: Icons.auto_awesome, title: 'مهندس البرومبتات', subtitle: 'حوّل فكرتك إلى Prompt احترافي', onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PromptPage()))),
        const _ToolCard(icon: Icons.image_outlined, title: 'مولّد الصور', subtitle: 'سيتم تفعيل توليد الصور في المرحلة التالية'),
        const _ToolCard(icon: Icons.branding_watermark_outlined, title: 'استوديو الهوية البصرية', subtitle: 'الشعارات والألوان والأنظمة البصرية'),
        const _ToolCard(icon: Icons.photo_library_outlined, title: 'معرض إبداعاتي', subtitle: 'تنظيم وحفظ أعمالك'),
        const SizedBox(height: 24),
        const Center(child: Text('AYMAN TRANTE  •  TRANTE CREATIVE', style: TextStyle(color: Colors.white54, fontSize: 11))),
      ],
    )),
  );
}

class _ToolCard extends StatelessWidget {
  final IconData icon; final String title; final String subtitle; final VoidCallback? onTap;
  const _ToolCard({required this.icon, required this.title, required this.subtitle, this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    color: const Color(0xFF151922), margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: gold.withOpacity(.18))),
    child: ListTile(contentPadding: const EdgeInsets.all(14), leading: Icon(icon, color: gold, size: 30),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(subtitle)),
      trailing: const Icon(Icons.chevron_left, color: gold), onTap: onTap),
  );
}

class PromptPage extends StatefulWidget {
  const PromptPage({super.key});
  @override State<PromptPage> createState() => _PromptPageState();
}
class _PromptPageState extends State<PromptPage> {
  final idea = TextEditingController();
  String result = '';
  bool busy = false;
  String? error;

  Future<void> generate() async {
    if (idea.text.trim().isEmpty || busy) return;
    setState(() { busy = true; error = null; result = ''; });
    try {
      final response = await http.post(
        Uri.parse('${AppConfig.apiBaseUrl}/api/prompt-engineer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'idea': idea.text.trim(), 'language': 'en'}),
      ).timeout(const Duration(seconds: 90));
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode >= 200 && response.statusCode < 300) {
        setState(() => result = (data['prompt'] ?? '').toString());
      } else {
        setState(() => error = (data['error'] ?? 'حدث خطأ في الخادم').toString());
      }
    } catch (_) {
      setState(() => error = 'تعذر الاتصال بالخادم. تأكد من تشغيله ومن عنوان الاتصال.');
    } finally { if (mounted) setState(() => busy = false); }
  }

  @override
  void dispose() { idea.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('مهندس البرومبتات')),
    body: Directionality(textDirection: TextDirection.rtl, child: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('صف فكرتك الإبداعية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      TextField(controller: idea, minLines: 4, maxLines: 8, decoration: const InputDecoration(hintText: 'مثال: إعلان فاخر لعلامة تجارية...')),
      const SizedBox(height: 14),
      FilledButton.icon(onPressed: busy ? null : generate,
        icon: busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.auto_awesome),
        label: Text(busy ? 'جارٍ إعداد البرومبت...' : 'إنشاء برومبت')),
      if (error != null) ...[const SizedBox(height: 14), Text(error!, style: const TextStyle(color: Colors.redAccent))],
      if (result.isNotEmpty) ...[const SizedBox(height: 20), const Text('النتيجة', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), SelectableText(result, style: const TextStyle(height: 1.5))],
    ])),
  );
}
