import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Dialogs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const DialogsShowcase(),
    );
  }
}

class DialogsShowcase extends StatelessWidget {
  const DialogsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D2137),
        title: const Text('Custom Dialogs', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildShowButton(context,
                          label: 'Hidden Apps Dialog',
                          onTap: () => _showHiddenAppsDialog(context)),
                      const SizedBox(height: 12),
                      _buildShowButton(context,
                          label: 'Search Bar Dialog',
                          onTap: () => _showSearchBarDialog(context)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      _buildShowButton(context,
                          label: 'Delete Content Dialog',
                          onTap: () => _showDeleteDialog(context)),
                      const SizedBox(height: 12),
                      _buildShowButton(context,
                          label: 'Unlock Magic Dialog',
                          onTap: () => _showUnlockDialog(context)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      _buildShowButton(context,
                          label: 'Privacy Info Dialog',
                          onTap: () => _showPrivacyDialog(context)),
                      const SizedBox(height: 12),
                      _buildShowButton(context,
                          label: 'App Animation Dialog',
                          onTap: () => _showAnimationDialog(context)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShowButton(BuildContext context,
      {required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label,
            textAlign: TextAlign.center, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  // ── Dialog 1: Hidden Apps ──────────────────────────────────────────────
  void _showHiddenAppsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => _BaseDialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 160,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 14,
                            color: const Color(0xFF6C3483),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              child: Row(children: [
                                Text('Utilities',
                                    style: TextStyle(color: Colors.white, fontSize: 7)),
                              ]),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.all(4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('App page',
                                    style: TextStyle(
                                        fontSize: 7, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 3),
                                _mockRow('Add shortcut'),
                                _mockRow('Add category'),
                                _mockRow('Sorting'),
                                _mockRow('Hidden apps', selected: true),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Positioned(
                      bottom: 8,
                      left: 8,
                      child: Icon(Icons.arrow_forward, size: 10, color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Hidden apps',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'You can recover the apps you hid from app page at any time here.',
              style: TextStyle(fontSize: 13, color: Color(0xFF6B7280), height: 1.4),
            ),
            const SizedBox(height: 20),
            _DialogButtons(
              onCancel: () => Navigator.pop(dialogContext),
              onConfirm: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mockRow(String text, {bool selected = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(children: [
        if (selected)
          const Icon(Icons.radio_button_checked, size: 6, color: Colors.blue)
        else
          const Icon(Icons.remove, size: 6, color: Colors.grey),
        const SizedBox(width: 2),
        Text(text, style: const TextStyle(fontSize: 6)),
      ]),
    );
  }

  // ── Dialog 2: Delete Content ───────────────────────────────────────────
  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => _StatefulDialog(
        builder: (setState, checked) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Delete content',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            const Text(
              'Are you sure to remove this content? You can access this file for 7 days in your trash.',
              style: TextStyle(fontSize: 13, color: Color(0xFF6B7280), height: 1.4),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Checkbox(
                value: checked,
                activeColor: const Color(0xFF2563EB),
                onChanged: (v) => setState(() {}),
              ),
              const Text('Do not show it anymore',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ]),
            const SizedBox(height: 16),
            _DialogButtons(
              onCancel: () => Navigator.pop(dialogContext),
              onConfirm: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      ),
    );
  }

  // ── Dialog 3: Privacy Info ─────────────────────────────────────────────
  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => _BaseDialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Privacy info',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            const Text(
              'The backups created with this functionality may contain some sensitive data.',
              style: TextStyle(fontSize: 13, color: Color(0xFF6B7280), height: 1.4),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(children: [
                Icon(Icons.auto_fix_high_outlined,
                    size: 20, color: Color(0xFF374151)),
                SizedBox(width: 10),
                Expanded(
                  child: Text('Automatic',
                      style: TextStyle(fontSize: 14, color: Color(0xFF374151))),
                ),
                Icon(Icons.keyboard_arrow_down,
                    size: 20, color: Color(0xFF374151)),
              ]),
            ),
            const SizedBox(height: 20),
            _DialogButtons(
              onCancel: () => Navigator.pop(dialogContext),
              onConfirm: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      ),
    );
  }

  // ── Dialog 4: Search Bar ───────────────────────────────────────────────
  void _showSearchBarDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => _RadioDialog(
        title: 'Search bar',
        description:
        'Select the search bar position. The page will continue to appear from the same side.',
        options: const ['Top', 'Bottom'],
        initialIndex: 0,
      ),
    );
  }

  // ── Dialog 5: App Animation ────────────────────────────────────────────
  void _showAnimationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => _RadioDialog(
        title: 'App animation',
        description: null,
        options: const ['Default', 'Fade in', 'Slide from left'],
        initialIndex: 0,
      ),
    );
  }

  // ── Dialog 6: Unlock Magic ─────────────────────────────────────────────
  void _showUnlockDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => _BaseDialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SizedBox(
                height: 140,
                width: double.infinity,
                child: CustomPaint(painter: _MagicBoxPainter()),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Unlock magic features',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Discover the amazing features we designed to empower your customization experience',
              style: TextStyle(fontSize: 13, color: Color(0xFF6B7280), height: 1.4),
            ),
            const SizedBox(height: 20),
            _DialogButtons(
              onCancel: () => Navigator.pop(dialogContext),
              onConfirm: () => Navigator.pop(dialogContext),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Reusable base dialog ───────────────────────────────────────────────────
class _BaseDialog extends StatelessWidget {
  final Widget child;
  const _BaseDialog({required this.child});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: child,
      ),
    );
  }
}

// ── Stateful dialog wrapper (for checkbox) ─────────────────────────────────
class _StatefulDialog extends StatefulWidget {
  final Widget Function(void Function(void Function()), bool checked) builder;
  const _StatefulDialog({required this.builder});

  @override
  State<_StatefulDialog> createState() => _StatefulDialogState();
}

class _StatefulDialogState extends State<_StatefulDialog> {
  bool _checked = true;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: widget.builder(
              (fn) => setState(fn),
          _checked,
        ),
      ),
    );
  }
}

// ── Radio dialog ───────────────────────────────────────────────────────────
class _RadioDialog extends StatefulWidget {
  final String title;
  final String? description;
  final List<String> options;
  final int initialIndex;

  const _RadioDialog({
    required this.title,
    required this.description,
    required this.options,
    required this.initialIndex,
  });

  @override
  State<_RadioDialog> createState() => _RadioDialogState();
}

class _RadioDialogState extends State<_RadioDialog> {
  late int _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            if (widget.description != null) ...[
              const SizedBox(height: 8),
              Text(
                widget.description!,
                style: const TextStyle(
                    fontSize: 13, color: Color(0xFF6B7280), height: 1.4),
              ),
            ],
            const SizedBox(height: 12),
            ...List.generate(widget.options.length, (i) {
              return GestureDetector(
                onTap: () => setState(() => _selected = i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selected == i
                              ? const Color(0xFF2563EB)
                              : const Color(0xFFD1D5DB),
                          width: 2,
                        ),
                      ),
                      child: _selected == i
                          ? Center(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Text(widget.options[i],
                        style: const TextStyle(
                            fontSize: 14, color: Color(0xFF1F2937))),
                  ]),
                ),
              );
            }),
            const SizedBox(height: 16),
            _DialogButtons(
              onCancel: () => Navigator.pop(context),
              onConfirm: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Cancel / Confirm buttons ───────────────────────────────────────────────
class _DialogButtons extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const _DialogButtons({required this.onCancel, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
        child: OutlinedButton(
          onPressed: onCancel,
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF6B7280),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(vertical: 13),
          ),
          child: const Text('Cancel', style: TextStyle(fontSize: 14)),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: ElevatedButton(
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 13),
          ),
          child: const Text('Confirm', style: TextStyle(fontSize: 14)),
        ),
      ),
    ]);
  }
}

// ── Magic Box custom painter ───────────────────────────────────────────────
class _MagicBoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final blackPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final bluePaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Box body
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.25, size.height * 0.55,
          size.width * 0.5, size.height * 0.4),
      blackPaint,
    );

    // Box flap left
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.25, size.height * 0.55)
        ..lineTo(size.width * 0.1, size.height * 0.38)
        ..lineTo(size.width * 0.45, size.height * 0.38)
        ..lineTo(size.width * 0.5, size.height * 0.55)
        ..close(),
      blackPaint,
    );

    // Box flap right
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.75, size.height * 0.55)
        ..lineTo(size.width * 0.9, size.height * 0.38)
        ..lineTo(size.width * 0.55, size.height * 0.38)
        ..lineTo(size.width * 0.5, size.height * 0.55)
        ..close(),
      Paint()..color = const Color(0xFF1A1A1A),
    );

    // Blue triangle
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.35, size.height * 0.3)
        ..lineTo(size.width * 0.5, size.height * 0.05)
        ..lineTo(size.width * 0.65, size.height * 0.3)
        ..close(),
      bluePaint,
    );

    // Decorative circles
    canvas.drawCircle(Offset(size.width * 0.15, size.height * 0.2), 6, bluePaint);
    canvas.drawCircle(Offset(size.width * 0.82, size.height * 0.15), 5, blackPaint);
    canvas.drawCircle(Offset(size.width * 0.78, size.height * 0.45), 4, bluePaint);
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.6), 3, strokePaint);

    // Lightning lines
    final linePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(size.width * 0.68, size.height * 0.1),
        Offset(size.width * 0.73, size.height * 0.22), linePaint);
    canvas.drawLine(Offset(size.width * 0.73, size.height * 0.22),
        Offset(size.width * 0.78, size.height * 0.12), linePaint);

    // Z-shape dots
    final dotPaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..strokeWidth = 2;
    canvas.drawLine(Offset(size.width * 0.08, size.height * 0.42),
        Offset(size.width * 0.14, size.height * 0.42), dotPaint);
    canvas.drawLine(Offset(size.width * 0.14, size.height * 0.42),
        Offset(size.width * 0.08, size.height * 0.5), dotPaint);
    canvas.drawLine(Offset(size.width * 0.08, size.height * 0.5),
        Offset(size.width * 0.14, size.height * 0.5), dotPaint);
  }

  @override
  bool shouldRepaint(_) => false;
}