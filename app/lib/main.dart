// బండి సంత — Phase 2: యాప్ ఫ్రేమ్ (థీమ్, కింది మెనూ, హోమ్ లిస్ట్ నమూనా డేటాతో)
import 'package:flutter/material.dart';
import 'data.dart';

const appName = 'బండి సంత';
const ink = Color(0xFF14213D);
const accent = Color(0xFFF59E0B);
const bg = Color(0xFFF6F4EF);

void main() => runApp(const BandiApp());

class BandiApp extends StatelessWidget {
  const BandiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: ink, primary: ink, secondary: accent, surface: Colors.white);
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: bg,
        appBarTheme: const AppBarTheme(backgroundColor: ink, foregroundColor: Colors.white, centerTitle: false),
        navigationBarTheme: NavigationBarThemeData(indicatorColor: accent.withValues(alpha: 0.25)),
      ),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const ComingSoon(icon: Icons.add_a_photo_outlined, title: 'వాహనం అమ్మండి', note: 'ఫోటోలు తీసి 3 స్టెప్స్‌లో పోస్ట్ చేయడం — Phase 4 లో వస్తుంది'),
      const ComingSoon(icon: Icons.favorite_border, title: 'సేవ్ చేసినవి', note: 'నచ్చిన వాహనాలు, సేవ్ చేసిన వెతుకులాటలు — Phase 6 లో'),
      const ComingSoon(icon: Icons.person_outline, title: 'నా వాహనాలు', note: 'లాగిన్, మీ లిస్టింగ్‌లు, ఫీజు, బూస్ట్ — Phase 4–5 లో'),
    ];
    return Scaffold(
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'హోమ్'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), selectedIcon: Icon(Icons.add_circle), label: 'అమ్మండి'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'సేవ్'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'నా వాహనాలు'),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String cat = '';
  String q = '';

  @override
  Widget build(BuildContext context) {
    final list = sampleVehicles.where((v) {
      if (cat.isNotEmpty && v.category != cat) return false;
      if (q.isNotEmpty && !'${v.title} ${v.place} ${v.district}'.toLowerCase().contains(q.toLowerCase())) return false;
      return true;
    }).toList()
      ..sort((a, b) => (b.featured ? 1 : 0) - (a.featured ? 1 : 0));

    return CustomScrollView(slivers: [
      SliverAppBar(
        pinned: true,
        expandedHeight: 150,
        title: Row(children: [
          Container(
            width: 30, height: 30,
            decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(8)),
            alignment: Alignment.center,
            child: const Text('బం', style: TextStyle(color: ink, fontWeight: FontWeight.w800, fontSize: 13)),
          ),
          const SizedBox(width: 10),
          const Text(appName, style: TextStyle(fontWeight: FontWeight.w700)),
        ]),
        flexibleSpace: FlexibleSpaceBar(
          background: Container(
            color: ink,
            padding: const EdgeInsets.fromLTRB(16, 96, 16, 12),
            alignment: Alignment.bottomCenter,
            child: TextField(
              onChanged: (s) => setState(() => q = s.trim()),
              decoration: InputDecoration(
                hintText: 'బ్రాండ్, మోడల్ లేదా ఊరు వెతకండి',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                isDense: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
        ),
      ),
      SliverToBoxAdapter(
        child: SizedBox(
          height: 56,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            children: [
              _chip('', '🔎 అన్నీ'),
              for (final c in categories) _chip(c.id, '${c.icon} ${c.te}'),
            ],
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        sliver: SliverToBoxAdapter(
          child: Text('${list.length} వాహనాలు · నమూనా డేటా', style: const TextStyle(color: Colors.black54)),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.all(12),
        sliver: SliverList.separated(
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) => VehicleCard(v: list[i]),
        ),
      ),
    ]);
  }

  Widget _chip(String id, String label) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(
          label: Text(label),
          selected: cat == id,
          onSelected: (_) => setState(() => cat = id),
          selectedColor: accent.withValues(alpha: 0.3),
        ),
      );
}

class VehicleCard extends StatelessWidget {
  final Vehicle v;
  const VehicleCard({super.key, required this.v});

  @override
  Widget build(BuildContext context) {
    final c = categoryOf(v.category);
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Color(0xFFE6E1D6))),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VehiclePage(v: v))),
        child: Row(children: [
          Container(
            width: 110, height: 100,
            color: const Color(0xFFEDEAE2),
            alignment: Alignment.center,
            child: Text(c.icon, style: const TextStyle(fontSize: 40)),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(fmtPrice(v.price), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
                  if (v.featured) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(6)),
                      child: const Text('★ ఫీచర్డ్', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ]),
                const SizedBox(height: 2),
                Text('${v.title} · ${v.year}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('${fuelTe(v.fuel)} · ${v.km} ${v.category == 'tractor' ? 'గంటలు' : 'కి.మీ.'}', style: const TextStyle(color: Colors.black54, fontSize: 13)),
                Text('📍 ${v.place}, ${v.district}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54, fontSize: 13)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class VehiclePage extends StatelessWidget {
  final Vehicle v;
  const VehiclePage({super.key, required this.v});

  @override
  Widget build(BuildContext context) {
    final c = categoryOf(v.category);
    return Scaffold(
      appBar: AppBar(title: Text(v.title)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          height: 200,
          decoration: BoxDecoration(color: const Color(0xFFEDEAE2), borderRadius: BorderRadius.circular(14)),
          alignment: Alignment.center,
          child: Text(c.icon, style: const TextStyle(fontSize: 80)),
        ),
        const SizedBox(height: 16),
        Text(fmtPrice(v.price), style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: ink)),
        Text('${v.title} · ${v.year}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          _pill('${c.icon} ${c.te}'),
          _pill(fuelTe(v.fuel)),
          _pill('${v.km} ${v.category == 'tractor' ? 'గంటలు' : 'కి.మీ.'}'),
          _pill('📍 ${v.place}'),
        ]),
        const SizedBox(height: 24),
        const Text('కాల్, WhatsApp, పోస్టర్, ఒప్పందం బటన్లు తర్వాతి phases లో వస్తాయి.', style: TextStyle(color: Colors.black54)),
      ]),
    );
  }

  Widget _pill(String t) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE6E1D6))),
        child: Text(t),
      );
}

class ComingSoon extends StatelessWidget {
  final IconData icon;
  final String title, note;
  const ComingSoon({super.key, required this.icon, required this.title, required this.note});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 56, color: ink.withValues(alpha: 0.5)),
              const SizedBox(height: 16),
              Text(note, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.black54)),
            ]),
          ),
        ),
      );
}
