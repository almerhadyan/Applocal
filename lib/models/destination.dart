/// Model data satu destinasi wisata.
class Destination {
  final int id;
  final String name;
  final String location;
  final String category; // Pantai / Gunung / Danau
  final double rating;
  final int price; // harga tiket (Rp)
  final String description;
  final String image;
  final List<String> facilities;
  final String openHours;
  final double lat; // dipakai untuk API cuaca
  final double lng;

  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.price,
    required this.description,
    required this.image,
    required this.facilities,
    required this.openHours,
    required this.lat,
    required this.lng,
  });

  /// Contoh: 35000 -> "Rp 35.000"
  String get priceText => formatRupiah(price);
}

String formatRupiah(int value) {
  final s = value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  return 'Rp $s';
}

const List<String> categories = ['Semua', 'Pantai', 'Gunung', 'Danau'];

/// Data dummy: cukup ditulis sekali di sini, dipakai di seluruh aplikasi.
const List<Destination> destinations = [
  Destination(
    id: 1,
    name: 'Gunung Bromo',
    location: 'Jawa Timur',
    category: 'Gunung',
    rating: 4.9,
    price: 35000,
    description:
        'Gunung berapi aktif dengan lautan pasir dan panorama matahari terbit '
        'yang terkenal. Nikmati sunrise dari Penanjakan lalu naik ke tepi kawah.',
    image: 'assets/images/bromo.png',
    facilities: ['Parkir', 'Warung', 'Sewa Jeep', 'Toilet'],
    openHours: '03.00 - 17.00 WIB',
    lat: -7.9425,
    lng: 112.9530,
  ),
  Destination(
    id: 2,
    name: 'Danau Toba',
    location: 'Sumatera Utara',
    category: 'Danau',
    rating: 4.8,
    price: 25000,
    description:
        'Danau vulkanik terbesar di Asia Tenggara dengan Pulau Samosir di '
        'tengahnya. Cocok untuk menikmati budaya Batak dan pemandangan danau.',
    image: 'assets/images/toba.png',
    facilities: ['Penginapan', 'Restoran', 'Kapal', 'Pusat Oleh-oleh'],
    openHours: '24 Jam',
    lat: 2.6845,
    lng: 98.8756,
  ),
  Destination(
    id: 3,
    name: 'Pantai Kelingking',
    location: 'Nusa Penida, Bali',
    category: 'Pantai',
    rating: 4.8,
    price: 10000,
    description:
        'Tebing berbentuk T-Rex dengan pantai berpasir putih di bawahnya. '
        'Spot foto favorit dengan pemandangan laut biru yang memukau.',
    image: 'assets/images/kelingking.png',
    facilities: ['Parkir', 'Warung', 'Toilet', 'Spot Foto'],
    openHours: '06.00 - 18.00 WITA',
    lat: -8.7500,
    lng: 115.4747,
  ),
  Destination(
    id: 4,
    name: 'Raja Ampat',
    location: 'Papua Barat Daya',
    category: 'Pantai',
    rating: 5.0,
    price: 500000,
    description:
        'Surga bawah laut dengan gugusan pulau karst dan terumbu karang '
        'terkaya di dunia. Ideal untuk snorkeling, diving, dan island hopping.',
    image: 'assets/images/rajaampat.png',
    facilities: ['Homestay', 'Sewa Alat Selam', 'Pemandu', 'Perahu'],
    openHours: '07.00 - 17.00 WIT',
    lat: -0.5,
    lng: 130.5,
  ),
  Destination(
    id: 5,
    name: 'Gunung Rinjani',
    location: 'Lombok, NTB',
    category: 'Gunung',
    rating: 4.9,
    price: 150000,
    description:
        'Gunung tertinggi kedua di Indonesia dengan Danau Segara Anak di '
        'kalderanya. Pendakian menantang dengan hadiah pemandangan luar biasa.',
    image: 'assets/images/rinjani.png',
    facilities: ['Porter', 'Pemandu', 'Camping Ground', 'Pos Pendakian'],
    openHours: '06.00 - 16.00 WITA',
    lat: -8.4115,
    lng: 116.4572,
  ),
  Destination(
    id: 6,
    name: 'Ranu Kumbolo',
    location: 'Lumajang, Jawa Timur',
    category: 'Danau',
    rating: 4.7,
    price: 30000,
    description:
        'Danau cantik di jalur pendakian Semeru, dikelilingi bukit hijau. '
        'Favorit pendaki untuk berkemah dan menikmati kabut pagi.',
    image: 'assets/images/ranukumbolo.png',
    facilities: ['Camping Ground', 'Toilet', 'Pos Jaga', 'Sumber Air'],
    openHours: '05.00 - 17.00 WIB',
    lat: -8.0113,
    lng: 112.9211,
  ),
];
