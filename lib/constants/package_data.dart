class PackageInfo {
  final String name;
  final int price;
  final String image;
  final int capacity;

  const PackageInfo({
    required this.name,
    required this.price,
    required this.image,
    required this.capacity,
  });
}

class PackageData {
  static const Map<int, PackageInfo> packages = {
    1: PackageInfo(
      name: "Staycation",
      price: 10000,
      image: "assets/images/stay.jpg",
      capacity: 25,
    ),
    2: PackageInfo(
      name: "Premium",
      price: 20000,
      image: "assets/images/hero.jpg",
      capacity: 50,
    ),
    3: PackageInfo(
      name: "Party Venue",
      price: 13000,
      image: "assets/images/partyy.jpg",
      capacity: 50,
    ),
  };

  static const List<String> packageNames = ["Staycation", "Premium", "Party Venue"];

  static const Map<String, int> durations = {
    "24hrs": 24,
    "12hrs": 12,
    "5hrs": 5,
  };

  static String getPackageName(int? id) {
    return packages[id]?.name ?? "";
  }

  static int getPackagePrice(int? id) {
    return packages[id]?.price ?? 0;
  }

  static int getPackageCapacity(int? id) {
    return packages[id]?.capacity ?? 0;
  }
}
