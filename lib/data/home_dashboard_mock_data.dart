class HomeCategory {
  const HomeCategory({
    required this.name,
    required this.iconAsset,
    this.listingCount,
  });

  final String name;
  final String iconAsset;
  final String? listingCount;
}

class ProductListing {
  const ProductListing({
    required this.id,
    required this.title,
    required this.priceNpr,
    required this.category,
    required this.location,
    required this.condition,
    required this.postedAt,
    required this.imageAsset,
    this.imageUrl,
    this.isVerifiedSeller = true,
  });

  final String id;
  final String title;
  final int priceNpr;
  final String category;
  final String location;
  final String condition;
  final String postedAt;
  final String imageAsset;
  final String? imageUrl;
  final bool isVerifiedSeller;
}

class ProductCollection {
  const ProductCollection({
    required this.title,
    required this.listings,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<ProductListing> listings;
}

class HomeDashboardMockData {
  HomeDashboardMockData._();

  static const heroImageAsset = 'assets/images/home_hero_connection.jpg';

  static const categories = [
    HomeCategory(
      name: 'Electronics',
      iconAsset: 'assets/icons/home_category_camera.svg',
    ),
    HomeCategory(
      name: 'Vehicles',
      iconAsset: 'assets/icons/home_category_car.svg',
    ),
    HomeCategory(
      name: 'Mobiles',
      iconAsset: 'assets/icons/home_category_phone.svg',
    ),
    HomeCategory(
      name: 'Computers',
      iconAsset: 'assets/icons/home_category_laptop.svg',
    ),
    HomeCategory(
      name: 'Furniture',
      iconAsset: 'assets/icons/home_category_armchair.svg',
    ),
    HomeCategory(
      name: 'Fashion',
      iconAsset: 'assets/icons/home_category_shirt.svg',
    ),
    HomeCategory(
      name: 'Services',
      iconAsset: 'assets/icons/home_category_wrench.svg',
    ),
    HomeCategory(
      name: 'Jobs',
      iconAsset: 'assets/icons/home_category_briefcase.svg',
    ),
    HomeCategory(
      name: 'Others',
      iconAsset: 'assets/icons/home_category_shapes.svg',
    ),
  ];

  static const popularCategories = [
    HomeCategory(
      name: 'Mobiles',
      iconAsset: 'assets/icons/home_category_phone.svg',
      listingCount: '2,480 listings',
    ),
    HomeCategory(
      name: 'Vehicles',
      iconAsset: 'assets/icons/home_category_car.svg',
      listingCount: '1,850 listings',
    ),
    HomeCategory(
      name: 'Furniture',
      iconAsset: 'assets/icons/home_category_armchair.svg',
      listingCount: '960 listings',
    ),
  ];

  static const collections = [
    ProductCollection(
      title: 'Recommended products',
      listings: [
        ProductListing(
          id: 'listing-iphone-13',
          title: 'iPhone 13 · 128 GB',
          priceNpr: 52000,
          category: 'Mobiles',
          location: 'Baneshwor, Kathmandu',
          condition: 'Like new',
          postedAt: '2 hours ago',
          imageAsset: 'assets/images/listing_iphone13.jpg',
        ),
        ProductListing(
          id: 'listing-macbook-air',
          title: 'MacBook Air M1 · 256 GB',
          priceNpr: 72000,
          category: 'Computers',
          location: 'Patan, Lalitpur',
          condition: 'Like new',
          postedAt: '3 hours ago',
          imageAsset: 'assets/images/listing_macbook.jpg',
        ),
      ],
    ),
    ProductCollection(
      title: 'Trending products',
      listings: [
        ProductListing(
          id: 'listing-honda-dio',
          title: 'Honda Dio · 2021',
          priceNpr: 165000,
          category: 'Vehicles',
          location: 'Koteshwor, Kathmandu',
          condition: 'Used',
          postedAt: '5 hours ago',
          imageAsset: 'assets/images/listing_honda_dio.jpg',
        ),
        ProductListing(
          id: 'listing-canon-eos',
          title: 'Canon EOS 200D II kit',
          priceNpr: 58000,
          category: 'Electronics',
          location: 'Lakeside, Pokhara',
          condition: 'Used',
          postedAt: '4 hours ago',
          imageAsset: 'assets/images/listing_canon_camera.jpg',
        ),
      ],
    ),
    ProductCollection(
      title: 'Products near you',
      subtitle: 'Great finds around Kathmandu',
      listings: [
        ProductListing(
          id: 'listing-study-desk',
          title: 'Solid wood study desk',
          priceNpr: 12000,
          category: 'Furniture',
          location: 'Kirtipur, Kathmandu',
          condition: 'Used',
          postedAt: '1 hour ago',
          imageAsset: 'assets/images/listing_desk.jpg',
        ),
        ProductListing(
          id: 'listing-trek-bike',
          title: 'Trek Marlin 5 mountain bike',
          priceNpr: 42000,
          category: 'Vehicles',
          location: 'Boudha, Kathmandu',
          condition: 'Like new',
          postedAt: '6 hours ago',
          imageAsset: 'assets/images/listing_trek_bike.jpg',
        ),
      ],
    ),
    ProductCollection(
      title: 'Recently added listings',
      listings: [
        ProductListing(
          id: 'listing-galaxy-s22',
          title: 'Samsung Galaxy S22',
          priceNpr: 39000,
          category: 'Mobiles',
          location: 'Chabahil, Kathmandu',
          condition: 'Like new',
          postedAt: '45 min ago',
          imageAsset: 'assets/images/listing_galaxy_s22.jpg',
        ),
        ProductListing(
          id: 'listing-sony-wh1000xm4',
          title: 'Sony WH-1000XM4',
          priceNpr: 19500,
          category: 'Electronics',
          location: 'Pulchowk, Lalitpur',
          condition: 'Like new',
          postedAt: '30 min ago',
          imageAsset: 'assets/images/listing_sony_headphones.jpg',
        ),
      ],
    ),
  ];
}
