import 'package:flutter/material.dart';
import 'data/isuku_data.dart';

void main() {
  runApp(const IsukuBurundiApp());
}

class IsukuBurundiApp extends StatefulWidget {
  const IsukuBurundiApp({super.key});

  @override
  State<IsukuBurundiApp> createState() => _IsukuBurundiAppState();
}

class _IsukuBurundiAppState extends State<IsukuBurundiApp> {
  bool _isKirundi = false;
  bool _entered = false;
  int _initialTab = 0;
  final List<IsukuReport> _reports = List.from(initialIsukuReports);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ISUKU BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF0277BD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F4),
      ),
      home: !_entered
          ? IsukuWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (tab) {
                setState(() {
                  _initialTab = tab;
                  _entered = true;
                });
              },
            )
          : IsukuMainShell(
              isKirundi: _isKirundi,
              initialTab: _initialTab,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddReport: (r) => setState(() => _reports.insert(0, r)),
              onUpdateReport: (index, newStatus, kg) {
                setState(() {
                  _reports[index].status = newStatus;
                  if (kg != null) {
                    _reports[index].kgCollected = kg;
                  }
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IsukuWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onEnter;

  const IsukuWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF0277BD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.eco, color: Colors.lightGreenAccent, size: 36),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'ISUKU BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Karitiye ifise isuku, imyuzurira ikingiwe, abantu bafise amagara meza. »'
                        : '« Un quartier propre, des inondations prévenues, une population en bonne santé. »',
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Gucungera imyanda ya pulasitike, gukingira imirere n’amagara y’abanyagihugu.'
                        : 'Gestion des déchets plastiques, prévention des inondations et santé communautaire.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.add_location_alt),
                label: Text(
                  rn ? 'MENYESHA IMYANDA / UMURERE' : 'SIGNALER DÉCHETS / CANIVEAU',
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(0),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0277BD),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.recycling),
                label: Text(
                  rn ? 'ABATORAGURA & SUIVI' : 'SUIVI & ESPACE COLLECTEURS',
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(2),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF1B5E20),
                  side: const BorderSide(color: Color(0xFF1B5E20), width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.health_and_safety),
                label: Text(
                  rn ? 'INAMA Z’ISUKU N’AMAGARA' : 'PRÉVENTION & SANTÉ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: () => onEnter(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IsukuMainShell extends StatefulWidget {
  final bool isKirundi;
  final int initialTab;
  final List<IsukuReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<IsukuReport> onAddReport;
  final void Function(int index, String newStatus, double? kg) onUpdateReport;
  final VoidCallback onBackHome;

  const IsukuMainShell({
    super.key,
    required this.isKirundi,
    required this.initialTab,
    required this.reports,
    required this.onLanguageChanged,
    required this.onAddReport,
    required this.onUpdateReport,
    required this.onBackHome,
  });

  @override
  State<IsukuMainShell> createState() => _IsukuMainShellState();
}

class _IsukuMainShellState extends State<IsukuMainShell> {
  late int _tab;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IsukuReportScreen(isKirundi: rn, reports: widget.reports, onAddReport: widget.onAddReport),
      IsukuDashboardScreen(isKirundi: rn, reports: widget.reports, onUpdateReport: widget.onUpdateReport),
      IsukuCollectorScreen(isKirundi: rn, reports: widget.reports, onUpdateReport: widget.onUpdateReport),
      IsukuPreventionScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: const Text('ISUKU BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline),
            selectedIcon: const Icon(Icons.add_circle),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: rn ? 'Suivi' : 'Responsables',
          ),
          NavigationDestination(
            icon: const Icon(Icons.recycling_outlined),
            selectedIcon: const Icon(Icons.recycling),
            label: rn ? 'Abatoragura' : 'Collecteurs',
          ),
          NavigationDestination(
            icon: const Icon(Icons.health_and_safety_outlined),
            selectedIcon: const Icon(Icons.health_and_safety),
            label: rn ? 'Isuku' : 'Prévention',
          ),
        ],
      ),
    );
  }
}

class IsukuReportScreen extends StatefulWidget {
  final bool isKirundi;
  final List<IsukuReport> reports;
  final ValueChanged<IsukuReport> onAddReport;

  const IsukuReportScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<IsukuReportScreen> createState() => _IsukuReportScreenState();
}

class _IsukuReportScreenState extends State<IsukuReportScreen> {
  String _kind = 'DECHET';
  String _category = 'Bouteilles & sachets plastiques';
  final _quartierCtrl = TextEditingController(text: 'Bujumbura — Quartier');
  final _descCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _quartierCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? 'ℹ️ Mode démo ata interineti. Ntukegere inzuzi zizuye canke imyanda iteje akaga.'
                : 'ℹ️ Mode démo hors-ligne. Ne vous approchez pas des cours d’eau dangereux ni des déchets médicaux.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1B5E20)),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'MENYESHA IKIBAZO' : 'NOUVEAU SIGNALEMENT',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF2E7D32)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _kind,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko' : 'Type de signalement',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'DECHET', child: Text('Dépôt sauvage de déchets')),
            DropdownMenuItem(value: 'CANIVEAU', child: Text('Caniveau bouché')),
            DropdownMenuItem(value: 'INONDATION', child: Text('Zone exposée aux inondations')),
          ],
          onChanged: (v) => setState(() => _kind = v ?? _kind),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _category,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro' : 'Catégorie',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'Bouteilles & sachets plastiques', child: Text('Bouteilles & sachets plastiques')),
            DropdownMenuItem(value: 'Caniveau rempli de plastiques', child: Text('Caniveau rempli de plastiques')),
            DropdownMenuItem(value: 'Accumulation de sable ou boue', child: Text('Accumulation de sable ou boue')),
            DropdownMenuItem(value: 'Accumulation importante d’eau', child: Text('Accumulation importante d’eau')),
            DropdownMenuItem(value: 'Déchets ménagers mélangés', child: Text('Déchets ménagers mélangés')),
          ],
          onChanged: (v) => setState(() => _category = v ?? _category),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _quartierCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Karitiye / Aho biri' : 'Quartier / Repère',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro vy’inyongera' : 'Description',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'RUNGIKA' : 'ENVOYER LE SIGNALEMENT'),
          onPressed: () {
            final ref = 'IS-2026-00${widget.reports.length + 1}';
            widget.onAddReport(
              IsukuReport(
                refId: ref,
                kind: _kind,
                category: _category,
                quartier: _quartierCtrl.text.trim().isEmpty ? 'Bujumbura' : _quartierCtrl.text.trim(),
                description: _descCtrl.text.trim().isEmpty ? 'Observation citoyenne enregistrée.' : _descCtrl.text.trim(),
                status: 'En cours de vérification',
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _descCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Vyabitswe. Inomero : $_lastRef'
                    : 'Signalement enregistré. Réf : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class IsukuDashboardScreen extends StatelessWidget {
  final bool isKirundi;
  final List<IsukuReport> reports;
  final void Function(int index, String newStatus, double? kg) onUpdateReport;

  const IsukuDashboardScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onUpdateReport,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reports.length,
      itemBuilder: (context, i) {
        final r = reports[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: r.kind == 'INONDATION' ? const Color(0xFF0277BD) : const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${r.kind} · ${r.refId}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11.5),
                      ),
                    ),
                    const Spacer(),
                    Text(r.date, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(r.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('📍 ${r.quartier}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 4),
                Text(r.description, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                Text('Statut : ${r.status}', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0277BD), fontSize: 12.5)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () => onUpdateReport(i, 'Confirmé', r.kgCollected),
                      child: const Text('Confirmer', style: TextStyle(fontSize: 12)),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
                      onPressed: () => onUpdateReport(i, 'Intervention réalisée', r.kgCollected),
                      child: const Text('Traité ✓', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class IsukuCollectorScreen extends StatefulWidget {
  final bool isKirundi;
  final List<IsukuReport> reports;
  final void Function(int index, String newStatus, double? kg) onUpdateReport;

  const IsukuCollectorScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onUpdateReport,
  });

  @override
  State<IsukuCollectorScreen> createState() => _IsukuCollectorScreenState();
}

class _IsukuCollectorScreenState extends State<IsukuCollectorScreen> {
  final _kgCtrl = TextEditingController(text: '5.0');

  @override
  void dispose() {
    _kgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalKg = widget.reports.fold<double>(0, (sum, r) => sum + (r.kgCollected ?? 0));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE1F5FE),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TOTAL PLASTIQUE COLLECTÉ (DÉMO)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                const SizedBox(height: 4),
                Text('${totalKg.toStringAsFixed(1)} kg', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0277BD))),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _kgCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Quantité à enregistrer (kg)',
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(widget.reports.length, (i) {
          final r = widget.reports[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(r.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('${r.quartier} · ${r.kgCollected != null ? "${r.kgCollected} kg" : "0 kg"}'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0277BD), foregroundColor: Colors.white),
                onPressed: () {
                  final val = double.tryParse(_kgCtrl.text.replaceAll(',', '.')) ?? 0;
                  widget.onUpdateReport(i, 'Intervention réalisée', (r.kgCollected ?? 0) + val);
                },
                child: const Text('Collecter'),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class IsukuPreventionScreen extends StatelessWidget {
  final bool isKirundi;
  const IsukuPreventionScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: isukuGuidesList.length,
      itemBuilder: (context, i) {
        final g = isukuGuidesList[i];
        final points = rn ? g.pointsRn : g.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(g.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? g.titleRn : g.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: points
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
