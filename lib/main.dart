import 'package:flutter/material.dart';

void main() {
  runApp(const AlMustafaTubeApp());
}

enum AccountTier { individual, family, kids, teens }

class AlMustafaTubeApp extends StatelessWidget {
  const AlMustafaTubeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المصطفى تيوب',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  AccountTier _tier = AccountTier.family;
  String _activeEmail = 'almustafa20130000@gmail.com';
  double _giftAmount = 100.0;
  final List<String> _bannedChannels = [];
  final List<String> _yellowAdmins = ['مشرف_المحتوى'];

  bool get isOwner =>
      _activeEmail.trim().toLowerCase() == 'almustafa20130000@gmail.com';

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildFeedTab(),
      _buildShortsTab(),
      _buildCommunityTab(),
      _buildMonetizationTab(),
      _buildAdminOrProfileTab(),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const Text('المصطفى تيوب'),
              if (isOwner) ...[
                const SizedBox(width: 6),
                const Icon(Icons.verified, color: Colors.blue, size: 20),
              ],
            ],
          ),
          actions: [
            DropdownButtonHideUnderline(
              child: DropdownButton<AccountTier>(
                value: _tier,
                items: const [
                  DropdownMenuItem(value: AccountTier.individual, child: Text('فردي')),
                  DropdownMenuItem(value: AccountTier.family, child: Text('عائلي')),
                  DropdownMenuItem(value: AccountTier.kids, child: Text('أطفال')),
                  DropdownMenuItem(value: AccountTier.teens, child: Text('يافعون')),
                ],
                onChanged: (v) => setState(() => _tier = v ?? AccountTier.family),
              ),
            ),
          ],
        ),
        body: tabs[_index],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.play_circle), label: 'مقاطع'),
            NavigationDestination(icon: Icon(Icons.forum), label: 'المجتمع'),
            NavigationDestination(icon: Icon(Icons.payments), label: 'الأرباح'),
            NavigationDestination(icon: Icon(Icons.admin_panel_settings), label: 'الإدارة'),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedTab() {
    final videos = [
      ('دروس القيم والأسرة', 'قناة المصطفى', true),
      ('أفلام وثائقية آمنة', 'سينمانا الآمنة', false),
      ('علوم وتقنية لليافعين', 'معمل المعرفة', false),
    ].where((v) => !_bannedChannels.contains(v.$2)).toList();

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (isOwner)
          const Card(
            color: Color(0xFFE3F2FD),
            child: ListTile(
              leading: Icon(Icons.campaign, color: Colors.blue),
              title: Text('إعلان مجاني حصري للمالك'),
              subtitle: Text('مفعّل تلقائيًا لحساب almustafa20130000@gmail.com'),
            ),
          ),
        ...videos.map(
          (v) => Card(
            child: ListTile(
              leading: const Icon(Icons.ondemand_video),
              title: Text(v.$1),
              subtitle: Row(
                children: [
                  Text(v.$2),
                  if (v.$3) ...[
                    const SizedBox(width: 4),
                    const
