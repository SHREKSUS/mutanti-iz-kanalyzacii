import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'news_page.dart';
import 'results_page.dart';
import 'history_page.dart';
import '../widgets/settings_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  final ScrollController _newsScrollController = ScrollController();
  final ScrollController _resultsScrollController = ScrollController();
  final ScrollController _historyScrollController = ScrollController();
  int _currentTab = 0;
  double _logoScale = 1.0;
  late AnimationController _logoAnimationController;
  late Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();
    _logoAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _logoAnimation = Tween<double>(begin: 1.0, end: 0.6).animate(
      CurvedAnimation(
        parent: _logoAnimationController,
        curve: Curves.easeInOut,
      ),
    );
    _logoAnimation.addListener(() {
      setState(() {
        _logoScale = _logoAnimation.value;
      });
    });

    _newsScrollController.addListener(() => _onScroll(_newsScrollController));
    _resultsScrollController.addListener(() => _onScroll(_resultsScrollController));
    _historyScrollController.addListener(() => _onScroll(_historyScrollController));
  }

  void _onScroll(ScrollController controller) {
    if (controller.hasClients) {
      final offset = controller.offset;
      if (offset > 10 && !_logoAnimationController.isCompleted) {
        _logoAnimationController.forward();
      } else if (offset <= 10 && !_logoAnimationController.isDismissed) {
        _logoAnimationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _newsScrollController.dispose();
    _resultsScrollController.dispose();
    _historyScrollController.dispose();
    _logoAnimationController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() {
      _currentTab = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // Calculate header height
  double _calculateHeaderHeight(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    // Base sizes at scale = 1.0
    final baseLogoHeight = 120.0;
    final baseTopPadding = 18.0;
    final baseBottomPadding = 18.0;
    
    // Current sizes with scale
    final currentTopPadding = baseTopPadding * _logoScale;
    final currentBottomPadding = baseBottomPadding * _logoScale;
    
    final navigationHeight = 56.0;
    final spaceBetween = 12.0;
    final contentGap = 20.0;
    
    // Minimum logo height
    final minLogoHeight = baseLogoHeight * _logoScale;
    
    return statusBarHeight + currentTopPadding + minLogoHeight + spaceBetween + navigationHeight + currentBottomPadding + contentGap;
  }

  void _showSettings() {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      builder: (BuildContext context) {
        return const SettingsDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    
    final headerHeight = _calculateHeaderHeight(context);
    
    return Scaffold(
      body: Stack(
        children: [
          // Main content with padding
          Padding(
            padding: EdgeInsets.only(top: headerHeight),
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentTab = index;
                });
              },
              children: [
                NewsPage(scrollController: _newsScrollController),
                ResultsPage(scrollController: _resultsScrollController),
                HistoryPage(scrollController: _historyScrollController),
              ],
            ),
          ),
          // Logo and Navigation with gradient - ON TOP of content
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Container(
                height: headerHeight,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color.fromRGBO(49, 93, 128, 1),
                      Color.fromRGBO(27, 70, 105, 1),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + (12 * _logoScale),
                  bottom: 14 * _logoScale,
                  left: 10,
                  right: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo with animation
                    SizedBox(
                      height: 150 * _logoScale,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Text(
                                'WorldSkills',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32 * _logoScale,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    // Navigation tabs anchored at bottom with underline
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildTab('News', 0),
                          const SizedBox(width: 60),
                          _buildTab('Results', 1),
                          const SizedBox(width: 60),
                          _buildTab('History', 2),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Settings button in top right corner
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 20,
            child: Material(
              color: Colors.transparent,
              child: IconButton(
                icon: const Icon(Icons.settings, color: Colors.white, size: 28),
                onPressed: _showSettings,
                tooltip: 'Settings',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _currentTab == index;
    return GestureDetector(
      onTap: () => _onTabChanged(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              style: TextStyle(
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: isSelected ? 17 : 16,
              ),
              child: Text(label),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 2,
            width: isSelected ? 42 : 36,
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}