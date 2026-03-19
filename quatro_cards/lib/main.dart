import 'package:flutter/material.dart';
 
void main() => runApp(const MyApp());
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Aula',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 201, 89, 182),
      ),
      home: const DashboardPage(),
    );
  }
}
 
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
 
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
 
    final isMobile = width < 600;
    final isTablet = width >= 600 && width <= 900;
 
    final cards = [
      const DashboardCard(
        title: 'Chamados Abertos',
        value: '120',
        color: Color.fromARGB(255, 61, 113, 143),
      ),
      const DashboardCard(
        title: 'Chamados Fechados',
        value: '65',
        color: Color.fromARGB(255, 98, 44, 129),
      ),
      const DashboardCard(
        title: 'Chamados Pendentes',
        value: '55',
        color: Color.fromARGB(255, 161, 140, 72),
      ),
      const DashboardCard(
        title: 'Chamados Vencidos',
        value: '13',
        color: Color.fromARGB(255, 122, 26, 26),
      ),
    ];
 
    Widget layout;
 
    if (isMobile) {
      layout = Column(
        children: cards
            .map((card) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: card,
                ))
            .toList(),
      );
    } else if (isTablet) {
      layout = Wrap(
        spacing: 12,
        runSpacing: 12,
        children: cards
            .map((card) => SizedBox(
                  width: (width / 2) - 24,
                  child: card,
                ))
            .toList(),
      );
    } else {
      layout = Row(
        children: cards
            .map((card) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: card,
                  ),
                ))
            .toList(),
      );
    }
 
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Aula')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: layout,
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
 
  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });
 
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        height: 130,
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
 
                const Spacer(),

                Flexible(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}