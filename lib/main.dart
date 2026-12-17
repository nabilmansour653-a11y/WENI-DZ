
import 'package:flutter/material.dart';

void main() {
  runApp(const WeniDZ());
}

class WeniDZ extends StatelessWidget {
  const WeniDZ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WENI DZ',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF087F70),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF087F70),
        foregroundColor: Colors.white,
        title: const Text(
          'WENI DZ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Center(
            child: Text(
              'بيع - شراء - تبادل - بكل سهولة',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              _mainButton('تبادل', Icons.swap_horiz),
              const SizedBox(width: 8),
              _mainButton('بيع', Icons.sell),
              const SizedBox(width: 8),
              _mainButton('شراء', Icons.shopping_bag),
            ],
          ),
          const SizedBox(height: 25),
          TextField(
            decoration: InputDecoration(
              hintText: 'ابحث عن منتج أو خدمة...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'الأقسام الرئيسية',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _category('الإلكترونيات', Icons.devices),
              _category('المنزل', Icons.chair),
              _category('الأناقة والإكسسوارات', Icons.checkroom),
              _category('السيارات', Icons.directions_car),
              _category('العقارات', Icons.home),
              _category('الحومة', Icons.location_city),
            ],
          ),
          const SizedBox(height: 28),
          const Text(
            'إعلانات الحومة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Text('اكتشف العروض والإعلانات القريبة منك'),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'الإعلانات الموثوقة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Text('ستظهر هنا الإعلانات الموثوقة'),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _mainButton(String title, IconData icon) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF087F70),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 17),
        ),
        onPressed: () {},
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 5),
            Text(title),
          ],
        ),
      ),
    );
  }

  static Widget _category(String title, IconData icon) {
    return SizedBox(
      width: 155,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Icon(icon, size: 30, color: const Color(0xFF087F70)),
              const SizedBox(height: 8),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
