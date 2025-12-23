import 'package:flutter/material.dart';
import '../models/result.dart';
import '../utils/data_loader.dart';
import 'result_detail_page.dart';

class ResultsPage extends StatefulWidget {
  final ScrollController? scrollController;
  
  const ResultsPage({super.key, this.scrollController});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  List<Result> _results = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  Future<void> _loadResults() async {
    try {
      final results = await DataLoader.loadResults();
      setState(() {
        _results = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Mock Data',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        // Medal images placeholder
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMedalIcon(Icons.emoji_events, Colors.amber),
            _buildMedalIcon(Icons.emoji_events, Colors.grey),
            _buildMedalIcon(Icons.emoji_events, Colors.brown),
          ],
        ),
        const SizedBox(height: 30),
        ..._results.map((result) => _buildResultCard(result)),
      ],
    );
  }

  Widget _buildMedalIcon(IconData icon, Color color) {
    return Icon(icon, size: 40, color: color);
  }

  Widget _buildResultCard(Result result) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultDetailPage(result: result),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Flag placeholder
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: result.flag.startsWith('http')
                    ? Image.network(result.flag, fit: BoxFit.cover)
                    : Image.asset(
                        result.flag,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.flag);
                        },
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ranking: ${result.ranking}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.amber, size: 20),
                      Text(' ${result.medals.gold}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.grey, size: 20),
                      Text(' ${result.medals.silver}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.brown, size: 20),
                      Text(' ${result.medals.bronze}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.blue, size: 20),
                      Text(' ${result.medals.excellence}'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

