import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart'; // Добавьте этот импорт
import '../models/result.dart';
import '../utils/data_loader.dart';
import '../widgets/marquee_text.dart';
import '../providers/theme_provider.dart'; // Импортируйте ваш ThemeProvider

class ResultDetailPage extends StatefulWidget {
  final Result result;

  const ResultDetailPage({super.key, required this.result});

  @override
  State<ResultDetailPage> createState() => _ResultDetailPageState();
}

class _ResultDetailPageState extends State<ResultDetailPage> {
  ResultDetail? _resultDetail;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResultDetail();
  }

  Future<void> _loadResultDetail() async {
    try {
      // Load data for the specific country by ID
      final detail = await DataLoader.loadResultDetailById(widget.result.id);
      
      // Check if detail is null and handle accordingly
      if (detail == null) {
        debugPrint('Loaded detail is null for ${widget.result.name}');
        setState(() {
          _resultDetail = ResultDetail(
            id: widget.result.id,
            flag: widget.result.flag,
            name: widget.result.name,
            gold: [],
            silver: [],
            bronze: [],
          );
          _isLoading = false;
        });
        return;
      }
      
      debugPrint('Loaded detail for ${widget.result.name}: gold=${detail.gold.length}, silver=${detail.silver.length}, bronze=${detail.bronze.length}');
      
      setState(() {
        _resultDetail = detail;
        _isLoading = false;
      });
    } catch (e, stackTrace) {
      debugPrint('Error loading result detail: $e');
      debugPrint('Stack trace: $stackTrace');
      // If data loading fails, create an empty ResultDetail
      final emptyDetail = ResultDetail(
        id: widget.result.id,
        flag: widget.result.flag,
        name: widget.result.name,
        gold: [],
        silver: [],
        bronze: [],
      );
      setState(() {
        _resultDetail = emptyDetail;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: true);
    final isDarkMode = themeProvider.isDarkMode;
    
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      ),
    );
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.blue[700] : Colors.blue,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text(
            'Results',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(
              color: isDarkMode ? Colors.blue : null,
            ))
          : _resultDetail == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'No data available',
                        style: TextStyle(
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey[800] : Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: widget.result.flag.startsWith('http')
                                ? Image.network(
                                    widget.result.flag,
                                    fit: BoxFit.cover,
                                  )
                                : Image.asset(
                                    widget.result.flag,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.flag,
                                        color: isDarkMode ? Colors.white : Colors.grey,
                                      );
                                    },
                                  ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _resultDetail!.name,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: isDarkMode ? Colors.white : Colors.black,
                                  ),
                                ),
                                Text(
                                  'Ranking: ${widget.result.ranking}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      _buildMedalSection(
                        'Gold',
                        Colors.amber,
                        _resultDetail!.gold,
                        isDarkMode,
                      ),
                      if (_resultDetail!.gold.isNotEmpty)
                        const SizedBox(height: 20),
                      _buildMedalSection(
                        'Silver',
                        Colors.grey[400]!,
                        _resultDetail!.silver,
                        isDarkMode,
                      ),
                      if (_resultDetail!.silver.isNotEmpty)
                        const SizedBox(height: 20),
                      _buildMedalSection(
                        'Bronze',
                        const Color(0xFFCD7F32), // Бронзовый цвет
                        _resultDetail!.bronze,
                        isDarkMode,
                      ),
                      if (_resultDetail!.gold.isEmpty &&
                          _resultDetail!.silver.isEmpty &&
                          _resultDetail!.bronze.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            'No winners data available',
                            style: TextStyle(
                              fontSize: 16,
                              color: isDarkMode ? Colors.grey[400] : Colors.grey,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildMedalSection(
    String title,
    Color color,
    List<Participant> participants,
    bool isDarkMode,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.emoji_events, color: color, size: 24),
            const SizedBox(width: 8),
            Text(
              '$title (${participants.length})',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        participants.isEmpty
            ? Padding(
                padding: const EdgeInsets.only(left: 32),
                child: Text(
                  'No $title medal winners',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              )
            : SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: participants.length,
                  itemBuilder: (context, index) {
                    final participant = participants[index];
                    return Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey[800] : Colors.grey[300],
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isDarkMode ? Colors.grey[600]! : Colors.grey[400]!,
                                width: 2,
                              ),
                            ),
                            child: participant.avatar.startsWith('http')
                                ? ClipOval(
                                    child: Image.network(
                                      participant.avatar,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Icon(
                                          Icons.person,
                                          size: 40,
                                          color: isDarkMode ? Colors.white : Colors.grey,
                                        );
                                      },
                                    ),
                                  )
                                : ClipOval(
                                    child: Image.asset(
                                      participant.avatar,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Icon(
                                          Icons.person,
                                          size: 40,
                                          color: isDarkMode ? Colors.white : Colors.grey,
                                        );
                                      },
                                    ),
                                  ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            participant.name,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            width: 100,
                            child: MarqueeText(
                              text: participant.skill,
                              style: TextStyle(
                                fontSize: 10,
                                color: isDarkMode ? Colors.grey[400] : Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
      ],
    );
  }
}