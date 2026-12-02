import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'login_screen.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.image,
    required this.place,
    required this.title,
    required this.highlight,
    required this.description,
  });

  final String image;
  final String place;
  final String title;
  final String highlight;
  final String description;
}

const _slides = [
  _OnboardingSlide(
    image: 'assets/images/raja_ampat.jpg',
    place: 'Kepulauan Nusantara',
    title: 'Temukan Surga',
    highlight: 'Tersembunyi',
    description: 'Jelajahi pantai eksotis, puncak gunung berapi, dan danau kaldera terbaik di Indonesia dalam satu aplikasi.',
  ),
  _OnboardingSlide(
    image: 'assets/images/bromo.jpg',
    place: 'Gunung & Puncak',
    title: 'Petualangan alam',
    highlight: 'menantimu',
    description: 'Rasakan serunya berburu matahari terbit, menyusuri jalur pendakian, dan menemukan cerita lokal.',
  ),
  _OnboardingSlide(
    image: 'assets/images/toba.jpg',
    place: 'Danau & Budaya',
    title: 'Liburan lokal',
    highlight: 'penuh cerita',
    description: 'Inspirasi perjalanan, tempat istimewa, dan pengalaman baru selalu dekat. Yuk, mulai jelajah Indonesia!',
  ),
];

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  final _pageController = PageController();
  late final AnimationController _openingController;
  late final Animation<double> _heroOpacity;
  late final Animation<Offset> _heroOffset;
  late final Animation<double> _copyOpacity;
  late final Animation<Offset> _copyOffset;
  late final Animation<double> _buttonScale;
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == _slides.length - 1;

  @override
  void initState() {
    super.initState();
    _openingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    );
    _heroOpacity = CurvedAnimation(
      parent: _openingController,
      curve: const Interval(0, 0.62, curve: Curves.easeOutCubic),
    );
    _heroOffset = Tween<Offset>(
      begin: const Offset(0, 0.07),
      end: Offset.zero,
    ).animate(_heroOpacity);
    _copyOpacity = CurvedAnimation(
      parent: _openingController,
      curve: const Interval(0.18, 0.82, curve: Curves.easeOutCubic),
    );
    _copyOffset = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(_copyOpacity);
    _buttonScale = CurvedAnimation(
      parent: _openingController,
      curve: const Interval(0.5, 1, curve: Curves.easeOutBack),
    );
    _openingController.forward();
  }

  @override
  void dispose() {
    _openingController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _openLogin() {
    final navigator = Navigator.of(context);
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(
          onBack: () {
            navigator.pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
            );
          },
        ),
      ),
    );
  }

  void _goNext() {
    if (_isLastPage) {
      _openLogin();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFFBF7), Color(0xFFFFF1E6)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 650),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: SizedBox.expand(
                  key: ValueKey('background-$_currentPage'),
                  child: Opacity(
                    opacity: 0.55,
                    child: Image.asset(
                      _slides[_currentPage].image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x99FFF8F0),
                      Color(0xD9FFF8F0),
                      Color(0xF2FFF8F0),
                    ],
                    stops: [0, 0.45, 1],
                  ),
                ),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _OnboardingBackdropPainter()),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final imageFlex = constraints.maxHeight < 700 ? 54 : 59;
                  return Column(
                    children: [
                      Expanded(
                        flex: imageFlex,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
                          child: FadeTransition(
                            opacity: _heroOpacity,
                            child: SlideTransition(
                              position: _heroOffset,
                              child: ScaleTransition(
                                scale: Tween<double>(
                                  begin: 0.96,
                                  end: 1,
                                ).animate(_heroOpacity),
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: _slides.length,
                                  onPageChanged: (page) =>
                                      setState(() => _currentPage = page),
                                  itemBuilder: (context, index) =>
                                      _OnboardingImagePanel(
                                        slide: _slides[index],
                                        onSkip: _openLogin,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 100 - imageFlex,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(22, 12, 22, 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _PageIndicator(
                                count: _slides.length,
                                currentPage: _currentPage,
                              ),
                              const SizedBox(height: 15),
                              Expanded(
                                child: FadeTransition(
                                  opacity: _copyOpacity,
                                  child: SlideTransition(
                                    position: _copyOffset,
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 360,
                                      ),
                                      reverseDuration: const Duration(
                                        milliseconds: 220,
                                      ),
                                      switchInCurve: Curves.easeOutCubic,
                                      switchOutCurve: Curves.easeInCubic,
                                      transitionBuilder: (child, animation) =>
                                          FadeTransition(
                                            opacity: animation,
                                            child: SlideTransition(
                                              position: Tween<Offset>(
                                                begin: const Offset(0.06, 0),
                                                end: Offset.zero,
                                              ).animate(animation),
                                              child: child,
                                            ),
                                          ),
                                      child: _SlideCopy(
                                        key: ValueKey(_currentPage),
                                        slide: _slides[_currentPage],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              ScaleTransition(
                                scale: _buttonScale,
                                child: _OnboardingButton(
                                  label: _isLastPage
                                      ? 'Mulai Jelajah'
                                      : 'Lanjut',
                                  onPressed: _goNext,
                                ),
                              ),
                              const SizedBox(height: 9),
                              Center(
                                child: Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    const Text(
                                      'Sudah siap berangkat? ',
                                      style: TextStyle(
                                        color: muted,
                                        fontSize: 12,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: _openLogin,
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text(
                                        'Masuk ke Akun',
                                        style: TextStyle(
                                          color: burntOrange,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 3),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingImagePanel extends StatelessWidget {
  const _OnboardingImagePanel({required this.slide, required this.onSkip});

  final _OnboardingSlide slide;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.18),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(slide.image, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x550F0804),
                    Colors.transparent,
                    Color(0xB30F0804),
                  ],
                  stops: [0, 0.48, 1],
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 16,
              child: Container(
                padding: const EdgeInsets.fromLTRB(7, 6, 12, 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: const BoxDecoration(
                        color: burntOrange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.explore_rounded,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                    const SizedBox(width: 7),
                    const Text(
                      'Jelajah Nusantara',
                      style: TextStyle(
                        color: ink,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 16,
              top: 19,
              child: TextButton(
                onPressed: onSkip,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
                child: const Text(
                  'Lewati',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 17,
              child: Row(
                children: [
                  Container(
                    constraints: const BoxConstraints(maxWidth: 205),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.96),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: burntOrange,
                          size: 19,
                        ),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'DESTINASI LOKAL',
                                style: TextStyle(
                                  color: burntOrange,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                slide.place,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: ink,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const _DestinationThumbs(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DestinationThumbs extends StatelessWidget {
  const _DestinationThumbs();

  static const _images = [
    'assets/images/bromo.jpg',
    'assets/images/penida.jpg',
    'assets/images/toba.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 78,
      height: 34,
      child: Stack(
        children: [
          for (var index = 0; index < _images.length; index++)
            Positioned(
              left: index * 22,
              child: Container(
                width: 34,
                height: 34,
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(_images[index], fit: BoxFit.cover),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SlideCopy extends StatelessWidget {
  const _SlideCopy({super.key, required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          slide.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: ink,
            fontSize: 27,
            height: 1.08,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
          ),
        ),
        Text(
          slide.highlight,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: burntOrange,
            fontSize: 29,
            height: 1.12,
            fontFamily: 'serif',
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 9),
        Text(
          slide.description,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: muted, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.count, required this.currentPage});

  final int count;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          width: index == currentPage ? 25 : 7,
          height: 7,
          margin: const EdgeInsets.only(right: 7),
          decoration: BoxDecoration(
            color: index == currentPage ? burntOrange : const Color(0xFFE9D4C7),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

class _OnboardingButton extends StatelessWidget {
  const _OnboardingButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 51,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF9E2F0C), Color(0xFFE15D20)],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: burntOrange.withValues(alpha: 0.2),
              blurRadius: 13,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 17,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingBackdropPainter extends CustomPainter {
  const _OnboardingBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      Offset(size.width * 1.02, size.height * 0.69),
      size.width * 0.31,
      Paint()..color = burntOrange.withValues(alpha: 0.045),
    );
    canvas.drawCircle(
      Offset(size.width * -0.08, size.height * 0.86),
      size.width * 0.3,
      Paint()..color = Colors.white.withValues(alpha: 0.58),
    );

    final contourPaint = Paint()
      ..color = burntOrange.withValues(alpha: 0.065)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var index = 0; index < 4; index++) {
      final y = size.height * 0.62 + index * 21;
      final path = Path()
        ..moveTo(size.width * 0.68, y)
        ..cubicTo(
          size.width * 0.82,
          y - 45,
          size.width * 0.9,
          y + 42,
          size.width * 1.1,
          y - 4,
        );
      canvas.drawPath(path, contourPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _OnboardingBackdropPainter oldDelegate) => false;
}
