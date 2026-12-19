import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomePage(),
    );
  }
}

// ---------------------------------------------------------------
// الصفحة الرئيسية
// ---------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter layout demo')),
      body: ListView(
        children: [
          Image.asset(
            'images/profile.jpg',
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),
          const TitleSection(
            name: 'Mount Fuji',
            location: 'Honshu ,Japan',
          ),
          ButtonSection(
            onCall: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CallPage()),
            ),
            onRoute: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ImagePage(
                  title: 'Route',
                  imagePath: 'images/profile.jpg',
                ),
              ),
            ),
            onShare: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ImagePage(
                  title: 'Share',
                  imagePath: 'images/profile.jpg',
                ),
              ),
            ),
          ),
          const TextSection(
            description:
                'Mount Fuji is the highest mountain in Japan, standing at '
                '3,776 meters above sea level. It is an active volcano and '
                'a symbol of the country, famous for its snow-capped cone. '
                'Visitors enjoy hiking, photography, and views from the '
                'nearby lakes.',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// قسم العنوان (Stateless)
// ---------------------------------------------------------------
class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// زر النجمة (Stateful: لأن قيمته تتغير عند الضغط)
// ---------------------------------------------------------------
class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: const EdgeInsets.all(0),
          alignment: Alignment.centerRight,
          icon: _isFavorited
              ? const Icon(Icons.star)
              : const Icon(Icons.star_border),
          color: Colors.red[500],
          onPressed: _toggleFavorite,
        ),
        SizedBox(width: 18, child: Text('$_favoriteCount')),
      ],
    );
  }
}

// ---------------------------------------------------------------
// قسم الأزرار الثلاثة (Stateless)
// ---------------------------------------------------------------
class ButtonSection extends StatelessWidget {
  const ButtonSection({
    super.key,
    required this.onCall,
    required this.onRoute,
    required this.onShare,
  });

  final VoidCallback onCall;
  final VoidCallback onRoute;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(
              color: color, icon: Icons.call, label: 'CALL', onTap: onCall),
          ButtonWithText(
              color: color, icon: Icons.near_me, label: 'ROUTE', onTap: onRoute),
          ButtonWithText(
              color: color, icon: Icons.share, label: 'SHARE', onTap: onShare),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// قسم النص (Stateless)
// ---------------------------------------------------------------
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

// ---------------------------------------------------------------
// صفحة Call: بطاقات بأسماء وأرقام، قابلة للتمرير
// ---------------------------------------------------------------
class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const List<Map<String, String>> contacts = [
    {'name': 'Walid Abobakar', 'phone': '+250 796 153 802'},
    {'name': 'Aline Uwase', 'phone': '+250 788 000 001'},
    {'name': 'Jean Claude', 'phone': '+250 788 000 002'},
    {'name': 'Grace Mukamana', 'phone': '+250 788 000 003'},
    {'name': 'Eric Habimana', 'phone': '+250 788 000 004'},
    {'name': 'Diane Ingabire', 'phone': '+250 788 000 005'},
    {'name': 'Patrick Niyonzima', 'phone': '+250 788 000 006'},
    {'name': 'Sandra Uwimana', 'phone': '+250 788 000 007'},
    {'name': 'Moses Kamau', 'phone': '+250 788 000 008'},
    {'name': 'Fatima Hassan', 'phone': '+250 788 000 009'},
    {'name': 'Ahmed Ali', 'phone': '+250 788 000 010'},
    {'name': 'Mary Johnson', 'phone': '+250 788 000 011'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(c['name']!),
              subtitle: Text(c['phone']!),
              trailing: const Icon(Icons.call, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------
// صفحة صورة (تُستخدم لـ Route و Share)
// ---------------------------------------------------------------
class ImagePage extends StatelessWidget {
  const ImagePage({super.key, required this.title, required this.imagePath});

  final String title;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
