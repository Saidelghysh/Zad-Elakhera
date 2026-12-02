import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';

/// مصحف بطابع ورقي هادئ، مع الحفاظ على صفحات المصحف العثماني المرفقة
/// داخل التطبيق وترقيم الصفحات الأصلي (١–٦٠٤).
class MushafPageScreen extends StatefulWidget {
  final int initialPage;
  const MushafPageScreen({super.key, this.initialPage = 1});

  @override
  State<MushafPageScreen> createState() => _MushafPageScreenState();
}

class _MushafPageScreenState extends State<MushafPageScreen> {
  static const Color _paper = Color(0xFFF7F1E3);
  static const Color _ink = Color(0xFF30291F);
  static const Color _ornament = Color(0xFF987743);
  late int _currentPage;
  int _pageViewKey = 0;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage.clamp(1, 604);
  }

  void _jumpToPage() {
    final controller = TextEditingController(text: '$_currentPage');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _paper,
        title: const Text(
          'الانتقال إلى صفحة',
          style: TextStyle(color: _ink, fontWeight: FontWeight.w700),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          style: const TextStyle(color: _ink),
          decoration: InputDecoration(
            hintText: 'رقم الصفحة من ١ إلى ٦٠٤',
            hintStyle: const TextStyle(color: Color(0xFF8A806F)),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: _ornament),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: _ornament, width: 2),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء', style: TextStyle(color: _ornament)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _ornament,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final page = int.tryParse(controller.text);
              if (page != null && page >= 1 && page <= 604) {
                setState(() {
                  _currentPage = page;
                  _pageViewKey++;
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('اذهب'),
          ),
        ],
      ),
    ).then((_) => controller.dispose());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      appBar: AppBar(
        backgroundColor: _paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'القرآن الكريم',
              style: TextStyle(
                color: _ink,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'الصفحة $_currentPage من ٦٠٤',
              style: const TextStyle(
                color: _ornament,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded, color: _ornament),
            tooltip: 'الانتقال إلى صفحة',
            onPressed: _jumpToPage,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Container(
          color: _paper,
          child: Theme(
            data: Theme.of(context).copyWith(
              brightness: Brightness.light,
              scaffoldBackgroundColor: _paper,
              colorScheme: const ColorScheme.light(
                primary: _ornament,
                onPrimary: Colors.white,
                surface: _paper,
                onSurface: _ink,
              ),
              iconTheme: const IconThemeData(color: _ornament),
            ),
            child: PageviewQuran(
              key: ValueKey(_pageViewKey),
              initialPageNumber: _currentPage,
              onPageChanged: (page) => setState(() => _currentPage = page),
              theme: const QcfThemeData(
                pageBackgroundColor: _paper,
                verseTextColor: _ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
