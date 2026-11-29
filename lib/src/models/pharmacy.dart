class Pharmacy {
  final String? id;
  final String name;

  /// Distance from the user in km. Calculated on the device when the location
  /// is available, otherwise the value stored in Firestore (if any) is used.
  final double? distanceKm;
  final double? latitude;
  final double? longitude;
  final bool open24h;
  final bool openNow;
  final bool expressDelivery;
  final double rating;
  final int reviews;
  final String phone;

  /// Optional asset image, e.g. assets/images/pharmacies/healthplus.png.
  /// If the file is missing the card shows a pharmacy icon instead.
  final String? imagePath;

  const Pharmacy({
    this.id,
    required this.name,
    this.distanceKm,
    this.latitude,
    this.longitude,
    required this.rating,
    required this.reviews,
    required this.phone,
    this.imagePath,
    this.open24h = false,
    this.openNow = true,
    this.expressDelivery = false,
  });

  String get statusText {
    if (open24h) return 'Open 24/7';
    return openNow ? 'Open now' : 'Closed';
  }

  bool get isOpen => open24h || openNow;

  Pharmacy copyWith({double? distanceKm}) {
    return Pharmacy(
      id: id,
      name: name,
      distanceKm: distanceKm ?? this.distanceKm,
      latitude: latitude,
      longitude: longitude,
      rating: rating,
      reviews: reviews,
      phone: phone,
      imagePath: imagePath,
      open24h: open24h,
      openNow: openNow,
      expressDelivery: expressDelivery,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'distanceKm': distanceKm,
        'latitude': latitude,
        'longitude': longitude,
        'open24h': open24h,
        'openNow': openNow,
        'expressDelivery': expressDelivery,
        'rating': rating,
        'reviews': reviews,
        'phone': phone,
        'imagePath': imagePath,
      };

  factory Pharmacy.fromMap(String id, Map<String, dynamic> map) {
    return Pharmacy(
      id: id,
      name: (map['name'] as String?) ?? '',
      distanceKm: (map['distanceKm'] as num?)?.toDouble(),
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      open24h: (map['open24h'] as bool?) ?? false,
      openNow: (map['openNow'] as bool?) ?? true,
      expressDelivery: (map['expressDelivery'] as bool?) ?? false,
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      reviews: (map['reviews'] as num?)?.toInt() ?? 0,
      phone: (map['phone'] as String?) ?? '',
      imagePath: map['imagePath'] as String?,
    );
  }
}

class Medicine {
  final String? id;
  final String name;
  final String strength;
  final int price; // Rs.
  final String pharmacy;
  final bool inStock;

  const Medicine({
    this.id,
    required this.name,
    required this.strength,
    required this.price,
    required this.pharmacy,
    this.inStock = true,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'strength': strength,
        'price': price,
        'pharmacy': pharmacy,
        'inStock': inStock,
      };

  factory Medicine.fromMap(String id, Map<String, dynamic> map) {
    return Medicine(
      id: id,
      name: (map['name'] as String?) ?? '',
      strength: (map['strength'] as String?) ?? '',
      price: (map['price'] as num?)?.toInt() ?? 0,
      pharmacy: (map['pharmacy'] as String?) ?? '',
      inStock: (map['inStock'] as bool?) ?? true,
    );
  }
}

// Demo data. It is only used to fill Firestore once (see PharmacyRepository.seedDemoData).
const List<Pharmacy> samplePharmacies = [
  Pharmacy(
    name: 'HealthPlus Pharmacy',
    distanceKm: 1.2,
    latitude: 6.9022,
    longitude: 79.8530,
    open24h: true,
    expressDelivery: true,
    rating: 4.6,
    reviews: 320,
    phone: '0112345601',
    imagePath: 'assets/images/pharmacies/healthplus.png',
  ),
  Pharmacy(
    name: 'City Care Pharmacy',
    distanceKm: 2.3,
    latitude: 6.8905,
    longitude: 79.8560,
    rating: 4.4,
    reviews: 210,
    phone: '0112345602',
    imagePath: 'assets/images/pharmacies/citycare.png',
  ),
  Pharmacy(
    name: 'Wellness Pharmacy',
    distanceKm: 3.1,
    latitude: 6.9115,
    longitude: 79.8620,
    expressDelivery: true,
    rating: 4.5,
    reviews: 178,
    phone: '0112345603',
    imagePath: 'assets/images/pharmacies/wellness.png',
  ),
  Pharmacy(
    name: 'Lanka Pharma',
    distanceKm: 4.0,
    latitude: 6.8740,
    longitude: 79.8605,
    openNow: false,
    rating: 4.2,
    reviews: 95,
    phone: '0112345604',
  ),
];

const List<Medicine> sampleMedicines = [
  Medicine(name: 'Paracetamol', strength: '500 mg • 10 tablets', price: 120, pharmacy: 'HealthPlus Pharmacy'),
  Medicine(name: 'Amoxicillin', strength: '250 mg • 10 capsules', price: 450, pharmacy: 'City Care Pharmacy'),
  Medicine(name: 'Cetirizine', strength: '10 mg • 10 tablets', price: 180, pharmacy: 'Wellness Pharmacy'),
  Medicine(name: 'Vitamin C', strength: '1000 mg • 20 tablets', price: 650, pharmacy: 'HealthPlus Pharmacy'),
  Medicine(name: 'Omeprazole', strength: '20 mg • 14 capsules', price: 320, pharmacy: 'Lanka Pharma', inStock: false),
  Medicine(name: 'Metformin', strength: '500 mg • 30 tablets', price: 280, pharmacy: 'City Care Pharmacy'),
  Medicine(name: 'Salbutamol Inhaler', strength: '100 mcg', price: 850, pharmacy: 'Wellness Pharmacy'),
  Medicine(name: 'ORS Sachets', strength: 'Pack of 5', price: 60, pharmacy: 'HealthPlus Pharmacy'),
];