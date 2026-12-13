# Happy--New--Year-2027
Happy new year 2027 wishes &amp; photo card app
import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const HappyNewYearApp());
}

class HappyNewYearApp extends StatelessWidget {
  const HappyNewYearApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Happy New Year 2027',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const HeartIntroScreen(),
    );
  }
}

class HeartIntroScreen extends StatefulWidget {
  const HeartIntroScreen({super.key});

  @override
  State<HeartIntroScreen> createState() => _HeartIntroScreenState();
}

class _HeartIntroScreenState extends State<HeartIntroScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _navTimer;

  static const String topName = 'SONIYA HAJONG';
  static const String caption27 =
      '২৭-এর নতুন আলোয় ভরে উঠুক প্রতিটি দিন, নতুন স্বপ্নে রঙিন হোক ২০২৭!';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    )..forward();

    _navTimer = Timer(const Duration(seconds: 7), _goToCardMaker);
  }

  void _goToCardMaker() {
    if (!mounted) return;
    _navTimer?.cancel();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const CardMakerScreen(
          initialRecipient: topName,
          initialWish: caption27,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _goToCardMaker,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final progress = _controller.value;
            final textOpacity =
                ((progress - 0.68) / 0.32).clamp(0.0, 1.0);

            return Stack(
              fit: StackFit.expand,
              children: [
                // রঙিন কণার লাভ অ্যানিমেশন
                CustomPaint(
                  painter: NeonHeartParticlePainter(progress: progress),
                ),

                // লাভের ঠিক ওপরে নাম
                Positioned(
                  top: 76,
                  left: 16,
                  right: 16,
                  child: Opacity(
                    opacity: textOpacity,
                    child: Text(
                      '💖 $topName 💖',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2.2,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.pinkAccent.withOpacity(0.95),
                            blurRadius: 18,
                          ),
                          Shadow(
                            color: Colors.purpleAccent.withOpacity(0.85),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // লাভের নিচে Happy New Year 2027 ও 27 ক্যাপশন
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 66,
                  child: Opacity(
                    opacity: textOpacity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'HAPPY NEW YEAR 2027',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.5,
                            color: Colors.amberAccent,
                            shadows: [
                              Shadow(
                                color: Colors.amber.withOpacity(0.9),
                                blurRadius: 18,
                              ),
                              Shadow(
                                color: Colors.pinkAccent.withOpacity(0.75),
                                blurRadius: 28,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          caption27,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.45,
                            color: Colors.white.withOpacity(0.95),
                            shadows: [
                              Shadow(
                                color: Colors.cyanAccent.withOpacity(0.6),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // স্কিপ বাটন
                Positioned(
                  bottom: 18,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: TextButton(
                      onPressed: _goToCardMaker,
                      child: const Text(
                        'স্কিপ করে কার্ড বানান →',
                        style: TextStyle(color: Colors.white54, fontSize: 13),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class NeonHeartParticlePainter extends CustomPainter {
  final double progress;
  NeonHeartParticlePainter({required this.progress});

  static const List<Color> _palette = [
    Color(0xFFFF2A85),
    Color(0xFF00F5D4),
    Color(0xFFFFBE0B),
    Color(0xFF9B5DE5),
    Color(0xFF00BBF9),
    Color(0xFFFF6B6B),
    Color(0xFFFFFFFF),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 12);
    final scale = min(size.width, size.height) * 0.0112;
    const int particleCount = 360;

    final morph =
        Curves.easeInOutCubic.transform((progress / 0.82).clamp(0.0, 1.0));
    final swirlAngle = (1.0 - morph) * 4.0;

    for (int i = 0; i < particleCount; i++) {
      final double t = (i / particleCount) * 2 * pi;

      final double hx = 16 * pow(sin(t), 3).toDouble();
      final double hy = -(13 * cos(t) -
              5 * cos(2 * t) -
              2 * cos(3 * t) -
              cos(4 * t))
          .toDouble();

      final double radialFactor = 0.25 + 0.75 * ((i * 37) % 100) / 100.0;
      final Offset targetOffset =
          Offset(hx * scale * radialFactor, hy * scale * radialFactor);

      final double startRadius =
          max(size.width, size.height) * (0.35 + (i % 7) * 0.08);
      final double startAngle = t + (i % 5) * 0.4 + swirlAngle;
      final Offset startOffset = Offset(
        cos(startAngle) * startRadius,
        sin(startAngle) * startRadius,
      );

      final Offset currentPos =
          center + Offset.lerp(startOffset, targetOffset, morph)!;

      final Color color = _palette[i % _palette.length];
      final double radius = 1.4 + (i % 4) * 0.7;

      final Paint glowPaint = Paint()
        ..color = color.withOpacity(0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7);
      canvas.drawCircle(currentPos, radius * 2.1, glowPaint);

      final Paint dotPaint = Paint()
        ..color = color.withOpacity((0.45 + 0.55 * morph).clamp(0.0, 1.0));
      canvas.drawCircle(currentPos, radius, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant NeonHeartParticlePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class CardMakerScreen extends StatefulWidget {
  final String initialRecipient;
  final String initialWish;

  const CardMakerScreen({
    super.key,
    this.initialRecipient = 'SONIYA HAJONG',
    this.initialWish =
        '২৭-এর নতুন আলোয় ভরে উঠুক প্রতিটি দিন, নতুন স্বপ্নে রঙিন হোক ২০২৭!',
  });

  @override
  State<CardMakerScreen> createState() => _CardMakerScreenState();
}

class _CardMakerScreenState extends State<CardMakerScreen> {
  int selectedTemplate = 1;
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final ScreenshotController _screenshotController = ScreenshotController();

  late final TextEditingController _recipientController;
  late final TextEditingController _wishController;
  final TextEditingController _senderController =
      TextEditingController(text: 'আপনার নাম');

  @override
  void initState() {
    super.initState();
    _recipientController = TextEditingController(text: widget.initialRecipient);
    _wishController = TextEditingController(text: widget.initialWish);
  }

  @override
  void dispose() {
    _recipientController.dispose();
    _wishController.dispose();
    _senderController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _shareCard() async {
    final Uint8List? imageBytes = await _screenshotController.capture();
    if (imageBytes != null) {
      final directory = await getTemporaryDirectory();
      final imagePath =
          await File('${directory.path}/happy_new_year_2027.png').create();
      await imagePath.writeAsBytes(imageBytes);

      await Share.shareXFiles(
        [XFile(imagePath.path)],
        text: 'Happy New Year 2027 — ${_recipientController.text} 💖✨',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('হ্যাপি নিউ ইয়ার ২০২৭ কার্ড মেকার 💖'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        actions: [
          IconButton(
            tooltip: 'লাভ অ্যানিমেশন দেখুন',
            icon: const Icon(Icons.favorite, color: Colors.pinkAccent),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const HeartIntroScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [1, 2, 3, 4].map((num) {
                final isSelected = selectedTemplate == num;
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isSelected ? Colors.amber : const Color(0xFF334155),
                    foregroundColor: isSelected ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      selectedTemplate = num;
                    });
                  },
                  child: Text('টেম্পলেট $num'),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Screenshot(
              controller: _screenshotController,
              child: _buildSelectedTemplate(),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.add_a_photo),
              label: Text(_selectedImage == null
                  ? 'যার জন্য উইশ করবেন তার ছবি দিন'
                  : 'ছবি পরিবর্তন করুন'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _recipientController,
              decoration: const InputDecoration(
                labelText: 'যাকে উইশ করছেন তার নাম',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _wishController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'হ্যাপি নিউ ইয়ার ক্যাপশন / শুভেচ্ছা বার্তা',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _senderController,
              decoration: const InputDecoration(
                labelText: 'আপনার নাম',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _shareCard,
              icon: const Icon(Icons.share),
              label: const Text('কার্ডটি শেয়ার / সেভ করুন'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
                textStyle: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoFrame({
    double size = 120,
    bool isCircle = true,
    Color borderColor = Colors.amber,
  }) {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isCircle ? null : BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 3.5),
          color: Colors.black26,
          image: _selectedImage != null
              ? DecorationImage(
                  image: FileImage(_selectedImage!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: _selectedImage == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_add_alt_1, size: 36, color: borderColor),
                  const SizedBox(height: 4),
                  Text('ছবি দিন',
                      style: TextStyle(fontSize: 12, color: borderColor)),
                ],
              )
            : null,
      ),
    );
  }

  Widget _buildSelectedTemplate() {
    switch (selectedTemplate) {
      case 1:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1A120B), Color(0xFF3C2A21)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.amber, width: 2.5),
          ),
          child: Column(
            children: [
              const Text('💖 HAPPY NEW YEAR 2027 💖',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                      letterSpacing: 1.2)),
              const SizedBox(height: 14),
              _buildPhotoFrame(
                  size: 125, isCircle: true, borderColor: Colors.amber),
              const SizedBox(height: 12),
              Text(_recipientController.text,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text(_wishController.text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.white70)),
              const SizedBox(height: 14),
              Text('শুভেচ্ছান্তে — ${_senderController.text}',
                  style: const TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: Colors.amberAccent)),
            ],
          ),
        );

      case 2:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.cyanAccent, width: 2),
          ),
          child: Column(
            children: [
              const Text('🎆 HAPPY NEW YEAR 2027 🎆',
                  style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.cyanAccent)),
              const SizedBox(height: 14),
              _buildPhotoFrame(
                  size: 130, isCircle: false, borderColor: Colors.cyanAccent),
              const SizedBox(height: 12),
              Text('For ${_recipientController.text}',
                  style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text(_wishController.text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.white)),
              const SizedBox(height: 14),
              Text('From: ${_senderController.text}',
                  style: const TextStyle(
                      fontSize: 13, color: Colors.cyanAccent)),
            ],
          ),
        );

      case 3:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFF1EB), Color(0xFFACE0F9)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text('🌸 হ্যাপি নিউ ইয়ার ২০২৭ 🌸',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF881337))),
              const SizedBox(height: 14),
              _buildPhotoFrame(
                  size: 120,
                  isCircle: true,
                  borderColor: const Color(0xFF881337)),
              const SizedBox(height: 12),
              
