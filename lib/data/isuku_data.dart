class IsukuReport {
  final String refId;
  final String kind; // DECHET, CANIVEAU, INONDATION
  final String category;
  final String quartier;
  final String description;
  String status; // En cours de vérification, Confirmé, Intervention réalisée
  double? kgCollected;
  final String date;

  IsukuReport({
    required this.refId,
    required this.kind,
    required this.category,
    required this.quartier,
    required this.description,
    required this.status,
    this.kgCollected,
    required this.date,
  });
}

class IsukuGuide {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const IsukuGuide({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

final List<IsukuReport> initialIsukuReports = [
  IsukuReport(
    refId: 'IS-2026-001',
    kind: 'DECHET',
    category: 'Bouteilles & sachets plastiques',
    quartier: 'Kinama (Démo)',
    description: 'Accumulation de bouteilles plastiques près d’un espace public.',
    status: 'Confirmé',
    kgCollected: 12.5,
    date: '18 déc. 2026',
  ),
  IsukuReport(
    refId: 'IS-2026-002',
    kind: 'CANIVEAU',
    category: 'Caniveau rempli de plastiques',
    quartier: 'Kamenge (Démo)',
    description: 'Écoulement d’eau bloqué par des déchets et du sable.',
    status: 'En cours de vérification',
    date: '17 déc. 2026',
  ),
  IsukuReport(
    refId: 'IS-2026-003',
    kind: 'INONDATION',
    category: 'Accumulation importante d’eau',
    quartier: 'Zone rivière / lac (Démo)',
    description: 'Observation citoyenne d’une montée d’eau après les pluies.',
    status: 'En cours de vérification',
    date: '16 déc. 2026',
  ),
];

const List<IsukuGuide> isukuGuidesList = [
  IsukuGuide(
    id: 'IG1',
    icon: '♻️',
    titleFr: 'Trier et valoriser les plastiques',
    titleRn: 'Gutandukanya ibishishwa vya pulasitike',
    pointsFr: [
      'Séparer les bouteilles plastiques des déchets ménagers et organiques.',
      'Conserver les matières propres pour faciliter la collecte et le recyclage.',
      'Les déchets médicaux ou dangereux doivent être confiés aux services habilités.',
    ],
    pointsRn: [
      'Tandukanya amacupa ya pulasitike n’indi myanda yo mu nzu.',
      'Bika neza ivyo bishishwa kugira bironderwe n’abatoragura.',
      'Imyanda ishobora gutera impanuka itegerezwa guhabwa ababijejwe.',
    ],
  ),
  IsukuGuide(
    id: 'IG2',
    icon: '🌧️',
    titleFr: 'Prévenir les inondations',
    titleRn: 'Gukingira imyuzurira',
    pointsFr: [
      'Ne jamais jeter de plastiques ni de déchets dans les caniveaux.',
      'Signaler rapidement les caniveaux bouchés avant les fortes pluies.',
      'Ne jamais s’approcher d’un cours d’eau dangereux ou d’une zone inondée.',
    ],
    pointsRn: [
      'Ntukate pulasitike canke imyanda mu mirere y’amazi.',
      'Menyesha hakiri kare imirere yazivye imbere y’imvura nyinshi.',
      'Ntukegere inzuzi zizuye canke ahantu hateye akaga.',
    ],
  ),
  IsukuGuide(
    id: 'IG3',
    icon: '💧',
    titleFr: 'Santé communautaire & hygiène',
    titleRn: 'Amagara n’isuku',
    pointsFr: [
      'Éliminer les eaux stagnantes pour limiter la prolifération des moustiques (paludisme).',
      'Se laver régulièrement les mains avec de l’eau propre et du savon.',
      'Consommer une eau potable pour prévenir le choléra et les maladies diarrhéiques.',
    ],
    pointsRn: [
      'Kuraho amazi adasigaye kugira umubu utagwira (malariya).',
      'Karaba intoki kenshi n’amazi meza n’isabuni.',
      'Nywa amazi meza yo kwirinda kolera n’izindi ndwara.',
    ],
  ),
];
