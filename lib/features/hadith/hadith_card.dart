import 'package:material_ui/material_ui.dart';

import 'hadith.dart';

/// Günün hadisi kartı. Arapça aslı varsa dokununca açılır.
class HadithCard extends StatefulWidget {
  const HadithCard({super.key, required this.hadith});
  final Hadith hadith;

  @override
  State<HadithCard> createState() => _HadithCardState();
}

class _HadithCardState extends State<HadithCard> {
  bool _showArabic = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final h = widget.hadith;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu_book_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text('Günün Hadisi', style: theme.textTheme.titleMedium),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Sahih', style: theme.textTheme.labelSmall),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text('“${h.text}”', style: theme.textTheme.bodyLarge?.copyWith(height: 1.55)),
            const SizedBox(height: 12),
            if (h.narrator != null)
              Text('Râvi: ${h.narrator}', style: theme.textTheme.bodySmall),
            Text(h.source, style: theme.textTheme.bodySmall),
            if (h.arabic != null) ...[
              const SizedBox(height: 8),
              TextButton.icon(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => setState(() => _showArabic = !_showArabic),
                icon: Icon(_showArabic ? Icons.expand_less : Icons.expand_more),
                label: Text(_showArabic ? 'Arapça aslını gizle' : 'Arapça aslını göster'),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                alignment: Alignment.topCenter,
                child: _showArabic
                    ? Text(
                        h.arabic!,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        style: theme.textTheme.titleMedium?.copyWith(height: 1.9),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
