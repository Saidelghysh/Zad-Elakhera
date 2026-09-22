import 'package:flutter/material.dart';
import 'package:qcf_quran/qcf_quran.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// شاشة قراءة المصحف بنظام "الصفحات الحقيقية" (٦٠٤ صفحة، نفس ترقيم
/// المصحف المطبوع)، بالتمرير من صفحة لصفحة — بدون أي اعتماد على إنترنت
/// (النصوص مرفقة بالكامل جوا التطبيق عبر مكتبة qcf_quran).
class MushafPageScreen extends StatefulWidget {
  final int initialPage;
  const MushafPageScreen({super.key, this.initialPage = 1});

  @override
  State<MushafPageScreen> createState() => _MushafPageScreenState();
}

class _MushafPageScreenState extends State<MushafPageScreen> {
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialPage;
  }

  void _jumpToPage() {
    final controller = TextEditingController(text: '$_currentPage');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.navyCard,
        title: Text('اذهب إلى صفحة', style: AppTextStyles.h3),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          style: AppTextStyles.body,
          decoration: const InputDecoration(hintText: 'رقم الصفحة (١-٦٠٤)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          TextButton(
            onPressed: () {
              final page = int.tryParse(controller.text);
              if (page != null && page >= 1 && page <= 604) {
                setState(() => _currentPage = page);
              }
              Navigator.pop(ctx);
            },
            child: Text('اذهب', style: TextStyle(color: AppColors.gold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.royalBlack,
      appBar: AppBar(
        title: Text('صفحة $_currentPage', style: AppTextStyles.h2),
        actions: [
          IconButton(
            icon: const Icon(Icons.pin_outlined),
            tooltip: 'اذهب إلى صفحة',
            onPressed: _jumpToPage,
          ),
        ],
      ),
      body: SafeArea(
        child: PageviewQuran(
          initialPageNumber: _currentPage,
          onPageChanged: (page) => setState(() => _currentPage = page),
          theme: QcfThemeData(
            pageBackgroundColor: AppColors.navyCard,
            verseTextColor: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
