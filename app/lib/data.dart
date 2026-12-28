// వాహన రకాలు + Phase 2 నమూనా వాహనాలు (Firebase కలిపాక నిజమైన డేటా వస్తుంది)

class Category {
  final String id, icon, te, en;
  const Category(this.id, this.icon, this.te, this.en);
}

const categories = <Category>[
  Category('bike', '🏍️', 'బైక్', 'Bike'),
  Category('scooter', '🛵', 'స్కూటర్', 'Scooter'),
  Category('car', '🚗', 'కార్', 'Car'),
  Category('auto', '🛺', 'ఆటో', 'Auto'),
  Category('tractor', '🚜', 'ట్రాక్టర్', 'Tractor'),
  Category('commercial', '🚚', 'వాణిజ్య వాహనం', 'Commercial'),
  Category('other', '🔧', 'ఇతర', 'Other'),
];

Category categoryOf(String id) =>
    categories.firstWhere((c) => c.id == id, orElse: () => categories.last);

class Vehicle {
  final String id, category, brand, model, fuel, place, district;
  final int year, price, km;
  final bool featured;
  const Vehicle({
    required this.id,
    required this.category,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.km,
    required this.fuel,
    required this.place,
    required this.district,
    this.featured = false,
  });
  String get title => '$brand $model';
}

const sampleVehicles = <Vehicle>[
  Vehicle(id: 's1', category: 'bike', brand: 'Hero', model: 'Splendor Plus', year: 2019, price: 45000, km: 30000, fuel: 'petrol', place: 'మక్తల్', district: 'నారాయణపేట', featured: true),
  Vehicle(id: 's2', category: 'scooter', brand: 'Honda', model: 'Activa 6G', year: 2021, price: 62000, km: 18000, fuel: 'petrol', place: 'నారాయణపేట', district: 'నారాయణపేట'),
  Vehicle(id: 's3', category: 'tractor', brand: 'Mahindra', model: '575 DI', year: 2016, price: 420000, km: 3200, fuel: 'diesel', place: 'మాగనూర్', district: 'నారాయణపేట'),
  Vehicle(id: 's4', category: 'car', brand: 'Maruti Suzuki', model: 'Swift', year: 2018, price: 465000, km: 52000, fuel: 'petrol', place: 'మహబూబ్‌నగర్', district: 'మహబూబ్‌నగర్'),
  Vehicle(id: 's5', category: 'auto', brand: 'Bajaj', model: 'RE Compact', year: 2020, price: 145000, km: 41000, fuel: 'cng', place: 'దేవరకద్ర', district: 'మహబూబ్‌నగర్'),
  Vehicle(id: 's6', category: 'scooter', brand: 'TVS', model: 'iQube', year: 2023, price: 88000, km: 6000, fuel: 'electric', place: 'మక్తల్', district: 'నారాయణపేట'),
];

/// ₹45,000 · ₹4.65 లక్షలు — సైట్‌లో లాగానే
String fmtPrice(int p) {
  if (p >= 100000) {
    final l = p / 100000;
    return '₹${l.toStringAsFixed(l == l.roundToDouble() ? 0 : 2)} లక్షలు';
  }
  final s = p.toString();
  if (s.length <= 3) return '₹$s';
  return '₹${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
}

String fuelTe(String f) => const {
      'petrol': 'పెట్రోల్',
      'diesel': 'డీజిల్',
      'cng': 'CNG',
      'electric': '⚡ ఎలక్ట్రిక్',
      'hybrid': 'హైబ్రిడ్',
    }[f] ??
    f;
