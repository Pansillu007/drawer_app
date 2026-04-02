import 'package:flutter/material.dart';

void main() => runApp(const NewsApp());

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  static const appTitle = 'News Reader';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      home: NewsHomePage(title: appTitle),
    );
  }
}

class NewsHomePage extends StatefulWidget {
  const NewsHomePage({super.key, required this.title});

  final String title;

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  int _selectedIndex = 0;

  // List of categories
  static const List<String> _categories = [
    'War',
    'Sports',
    'Business',
    'Health',
  ];

  // Sample news data for each category
  final List<Map<String, String>> _newsData = [
    {
      'title': 'War',
      'image': 'https://www.aljazeera.com/wp-content/uploads/2026/04/2026-04-01T125124Z_1787453965_RC2BGKATGGHQ_RTRMADP_3_IRAN-CRISIS-1775085078.jpg?resize=730%2C410&quality=80',
      'description':
          'Iran war live: Trump claims goals nearing completion, vows to ‘finish job’',
    },
    {
      'title': 'Champions League Final Highlights',
      'image': 'https://img.olympics.com/images/image/private/t_s_16_9_g_auto/t_s_w1460/f_auto/primary/rvgg1pzokkgyasiuwqie',
      'description':
          'An incredible match with unexpected twists and a thrilling penalty shootout.',
    },
    {
      'title': 'Stock Markets Surge',
      'image': 'https://deadline.com/wp-content/uploads/2021/06/Stocks-Rising.jpg?w=681&h=383&crop=1',
      'description':
          'Global stock markets experience a significant rise due to tech sector growth.',
    },
    {
      'title': 'Health Tips for a Busy Lifestyle',
      'image': 'https://www.eggoz.com/cdn/shop/articles/Tips_for_a_healthy_lifestyle.jpg?v=1734009785',
      'description':
          'Simple habits you can adopt every day to stay healthy despite a hectic schedule.',
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Close the drawer
  }

  @override
  Widget build(BuildContext context) {
    final news = _newsData[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.title} - ${_categories[_selectedIndex]}'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'News Categories',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
            for (int i = 0; i < _categories.length; i++)
              ListTile(
                title: Text(_categories[i]),
                selected: _selectedIndex == i,
                onTap: () => _onItemTapped(i),
              ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              news['title']!,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Image.network(news['image']!),
            const SizedBox(height: 16),
            Text(
              news['description']!,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}