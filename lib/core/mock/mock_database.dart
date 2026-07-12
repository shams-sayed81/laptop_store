import '../../features/catalog/domain/entities/brand.dart';
import '../../features/catalog/domain/entities/category.dart';
import '../../features/catalog/domain/entities/laptop.dart';
import '../../features/catalog/domain/entities/description_block.dart';
import '../../features/catalog/domain/entities/store.dart';
import '../../features/cart_wishlist/domain/entities/cart_item.dart';
import '../../features/orders/domain/entities/order.dart';
import '../../features/authentication/domain/entities/user.dart';
import '../../features/catalog/domain/entities/review.dart';

class MockDatabase {
  // Banners
  static final List<Map<String, String>> banners = [
    {
      'title': '20% Discount',
      'subtitle': 'on your first purchase',
      'imageUrl': 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
      'tag': 'Shop now',
    },
    {
      'title': 'Creators Unleashed',
      'subtitle': 'MacBook Pro M3 Max now in stock',
      'imageUrl': 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800',
      'tag': 'Discover',
    },
    {
      'title': 'Ultimate Gaming',
      'subtitle': 'RTX 4090 Laptops Are Here',
      'imageUrl': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
      'tag': 'Gear Up',
    }
  ];

  // Brands
  static final List<Brand> brands = [
    const Brand(id: 'apple', name: 'Apple', logoUrl: 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=200', laptopCount: 4),
    const Brand(id: 'asus', name: 'ASUS ROG', logoUrl: 'https://images.unsplash.com/photo-1618424181497-157f25b6ddd5?w=200', laptopCount: 6),
    const Brand(id: 'lenovo', name: 'Lenovo', logoUrl: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=200', laptopCount: 5),
    const Brand(id: 'dell', name: 'Dell', logoUrl: 'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=200', laptopCount: 4),
    const Brand(id: 'hp', name: 'HP Spectre', logoUrl: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=200', laptopCount: 3),
    const Brand(id: 'razer', name: 'Razer', logoUrl: 'https://images.unsplash.com/photo-1607604276583-eef5d076aa5f?w=200', laptopCount: 2),
  ];

  // Categories
  static final List<Category> categories = [
    const Category(id: 'gaming', name: 'Gaming Laptops', iconName: 'gamecontroller', laptopCount: 8),
    const Category(id: 'creator', name: 'Creators & Design', iconName: 'brush', laptopCount: 6),
    const Category(id: 'ultrabook', name: 'Ultrabooks', iconName: 'laptop', laptopCount: 5),
    const Category(id: 'business', name: 'Business Pro', iconName: 'briefcase', laptopCount: 5),
  ];

  // Stores
  static final List<Store> stores = [
    const Store(
      id: 'store_alpha',
      name: 'Alpha Electronics',
      description: 'Premium certified seller specializing in high-end creators and gaming gear.',
      logoUrl: 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
      rating: 4.8,
      reviewsCount: 320,
      location: 'New York, USA',
      isCertified: true,
    ),
    const Store(
      id: 'store_nexus',
      name: 'Nexus Tech Store',
      description: 'Official partner of ASUS and Lenovo. Best prices and local warranty.',
      logoUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      rating: 4.6,
      reviewsCount: 145,
      location: 'London, UK',
      isCertified: true,
    ),
    const Store(
      id: 'store_matrix',
      name: 'Matrix Systems',
      description: 'Specialists in custom RAM, storage upgrades, and gaming rigs.',
      logoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      rating: 4.4,
      reviewsCount: 98,
      location: 'Dubai, UAE',
      isCertified: false,
    ),
  ];

  // Laptops Database
  static final List<Laptop> laptops = [
    // Gaming
    const Laptop(
      id: 'laptop_asus_rog1',
      name: 'ASUS ROG Zephyrus G16',
      brand: 'ASUS ROG',
      category: 'Gaming Laptops',
      description: 'The ASUS ROG Zephyrus G16 features an ultra-premium CNC aluminum chassis, a stunning OLED 240Hz Nebula Display, and Intel Core Ultra 9 with RTX 4090. Perfect for elite gamers and demanding 3D designers.',
      price: 2899.99,
      oldPrice: 3199.99,
      rating: 4.9,
      reviewsCount: 42,
      imageUrl: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
      images: [
        'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
        'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
        'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800'
      ],
      specs: {
        'Processor': 'Intel Core Ultra 9 185H',
        'Memory': '32GB LPDDR5X',
        'Storage': '2TB NVMe PCIe 4.0 SSD',
        'Graphics': 'NVIDIA GeForce RTX 4090 (16GB GDDR6)',
        'Display': '16" QHD+ OLED, 240Hz, 100% DCI-P3',
        'Weight': '1.85 kg',
        'OS': 'Windows 11 Home',
        'Warranty': '2 Years International',
      },
      storeId: 'store_nexus',
      storeName: 'Nexus Tech Store',
      isAvailable: true,
      isHotDeal: true,
      stockCount: 5,
      gallery: [
        GalleryImage(url: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800', type: 'product'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800', type: 'product'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800', type: 'product'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=800', type: 'lifestyle'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1511512578047-dfb367046420?w=800', type: 'lifestyle'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1548484352-ea579e5233a8?w=800', type: 'promo'),
      ],
      richDescription: [
        ShowcaseBlock(
          title: 'Powered by Intel Core Ultra 9 AI Processor',
          description: 'Unlock smart acceleration. The Intel Core Ultra 9 185H features integrated NPU units to handle complex AI tasks, auto-framing, and smart rendering with up to 70% better power efficiency.',
          imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800',
        ),
        FeatureBlock(
          title: 'Stunning 240Hz OLED Nebula Display',
          description: '100% DCI-P3 color gamut, Delta E < 1 calibration, 0.2ms response time, and VESA DisplayHDR True Black 500 for infinite contrast ratios.',
          imageUrl: 'https://images.unsplash.com/photo-1585076694015-a6157f8dd845?w=800',
          icon: 'screen',
          layout: 'imageLeft',
        ),
        FeatureBlock(
          title: 'Liquid Metal Thermal Cooling',
          description: 'ROG intelligent cooling uses liquid metal on the CPU with an advanced vapor chamber and tri-fan technology — keeping graphics at full speed, silently.',
          imageUrl: 'https://images.unsplash.com/photo-1563206767-5b18f218e8de?w=800',
          icon: 'chassis',
          layout: 'imageRight',
        ),
        ShowcaseBlock(
          title: 'NVIDIA RTX 4090 — Unleashed',
          description: 'Real-time ray tracing, DLSS 3 frame generation, and next-gen video encoding at 115W TGP for unmatched rendering in Blender and Unreal Engine.',
          imageUrl: 'https://images.unsplash.com/photo-1591488320449-011701bb6704?w=800',
        ),
        ExpandableSectionsBlock(
          sections: [
            SectionItem(title: 'Display Details', content: '16-inch 16:10 OLED, QHD+ (2560×1600), 240Hz, 0.2ms, 100% DCI-P3, G-SYNC compatible, Pantone validated.'),
            SectionItem(title: 'Battery & Power', content: '90Wh battery, fast charging to 50% in 30 minutes. Includes 240W power adapter.'),
            SectionItem(title: 'Design & Build', content: 'CNC-milled aluminum, 1.49cm thin, 1.85kg. Signature Slash Lighting on the lid.'),
            SectionItem(title: 'Connectivity & Ports', content: 'Thunderbolt 4, USB 3.2 Gen 2 (×3), HDMI 2.1, UHS-II SD Card, Wi-Fi 6E, Bluetooth 5.3.'),
            SectionItem(title: 'What\'s in the Box', content: 'ROG Zephyrus G16, 240W AC Adapter, ROG Protective Sleeve, Warranty card.'),
            SectionItem(title: 'Warranty', content: '2-Year International Warranty with local onsite support and first-year battery cover.'),
          ],
        ),
      ],
    ),
    const Laptop(
      id: 'laptop_razer_blade16',
      name: 'Razer Blade 16 Dual OLED',
      brand: 'Razer',
      category: 'Gaming Laptops',
      description: 'Armed with the Intel Core i9-14900HX processor and NVIDIA RTX 4080 graphics, this laptop sports the world\'s first dual-mode Mini-LED display, shifting between ultra-crisp 4K 120Hz and fast FHD+ 240Hz.',
      price: 3299.99,
      oldPrice: 3499.99,
      rating: 4.8,
      reviewsCount: 18,
      imageUrl: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
      images: [
        'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
        'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=800'
      ],
      specs: {
        'Processor': 'Intel Core i9-14900HX',
        'Memory': '32GB DDR5 5600MHz',
        'Storage': '1TB PCIe 4.0 NVMe SSD',
        'Graphics': 'NVIDIA GeForce RTX 4080 (12GB GDDR6)',
        'Display': '16" Dual Mini-LED (4K 120Hz / FHD+ 240Hz)',
        'Weight': '2.45 kg',
        'OS': 'Windows 11 Pro',
        'Warranty': '1 Year Limited',
      },
      storeId: 'store_alpha',
      storeName: 'Alpha Electronics',
      isAvailable: true,
      isHotDeal: false,
      stockCount: 3,
    ),

    // Creator & Design
    const Laptop(
      id: 'laptop_apple_mbp16',
      name: 'MacBook Pro 16" M3 Max',
      brand: 'Apple',
      category: 'Creators & Design',
      description: 'MacBook Pro blasts forward with the M3 Max chip. Built on 3-nanometer technology and featuring an all-new GPU architecture, it is the most advanced chip ever built for a personal computer.',
      price: 3499.99,
      oldPrice: 3799.99,
      rating: 5.0,
      reviewsCount: 88,
      imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800',
      images: [
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800',
        'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=800'
      ],
      specs: {
        'Processor': 'Apple M3 Max (16-core CPU)',
        'Memory': '48GB Unified Memory',
        'Storage': '1TB Superfast SSD',
        'Graphics': '40-core GPU, Hardware Ray Tracing',
        'Display': '16.2" Liquid Retina XDR, 120Hz ProMotion',
        'Weight': '2.16 kg',
        'OS': 'macOS Sequoia',
        'Warranty': '1 Year Apple Care',
      },
      storeId: 'store_alpha',
      storeName: 'Alpha Electronics',
      isAvailable: true,
      isHotDeal: true,
      stockCount: 8,
      gallery: [
        GalleryImage(url: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800', type: 'product'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=800', type: 'product'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800', type: 'lifestyle'),
        GalleryImage(url: 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=800', type: 'promo'),
      ],
      richDescription: [
        ShowcaseBlock(
          title: 'Liquid Retina XDR — Extreme Dynamic Range',
          description: '1600 nits peak brightness, 1,000,000:1 contrast, ProMotion 120Hz. The most advanced display ever on a Mac.',
          imageUrl: 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=800',
        ),
        FeatureBlock(
          title: '3-Nanometer Apple Silicon',
          description: 'Industry-first 3nm technology. Billions of transistors on a single chip deliver desktop-class performance with near-silent cooling.',
          imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800',
          icon: 'cpu',
          layout: 'imageLeft',
        ),
        FeatureBlock(
          title: 'Up to 22 Hours Battery Life',
          description: 'The longest battery life ever in a Mac. Works all day — and night. Just as fast on battery as on power.',
          imageUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800',
          icon: 'battery',
          layout: 'imageRight',
        ),
        ExpandableSectionsBlock(
          sections: [
            SectionItem(title: 'Performance', content: 'Renders multiple streams of 8K video, compiles massive codebases in seconds, and handles ML workloads without breaking a sweat.'),
            SectionItem(title: 'Battery', content: '100Wh, up to 22 hours. 140W fast charging via MagSafe 3.'),
            SectionItem(title: 'What\'s in the Box', content: 'MacBook Pro 16", 140W USB-C Power Adapter, USB-C to MagSafe 3 Cable (2m).'),
            SectionItem(title: 'Warranty', content: '1-Year Limited Warranty + 90 days technical support. Eligible for AppleCare+.'),
          ],
        ),
      ],
    ),
    const Laptop(
      id: 'laptop_dell_xps15',
      name: 'Dell XPS 15 9530 OLED',
      brand: 'Dell',
      category: 'Creators & Design',
      description: 'Machined from premium CNC aluminum and aerospace carbon fiber, the Dell XPS 15 offers a breathtaking 3.5K OLED touchscreen, making it a masterclass in portable video editing and photography.',
      price: 2199.99,
      oldPrice: 2399.99,
      rating: 4.7,
      reviewsCount: 35,
      imageUrl: 'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=800',
      images: [
        'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=800',
        'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800'
      ],
      specs: {
        'Processor': 'Intel Core i9-13900H',
        'Memory': '32GB DDR5 4800MHz',
        'Storage': '1TB NVMe SSD',
        'Graphics': 'NVIDIA GeForce RTX 4060 (8GB GDDR6)',
        'Display': '15.6" 3.5K OLED Touch, 400 nits',
        'Weight': '1.92 kg',
        'OS': 'Windows 11 Pro',
        'Warranty': '1 Year Premium Support',
      },
      storeId: 'store_matrix',
      storeName: 'Matrix Systems',
      isAvailable: true,
      isHotDeal: false,
      stockCount: 6,
    ),

    // Ultrabook
    const Laptop(
      id: 'laptop_hp_spectre14',
      name: 'HP Spectre x360 14',
      brand: 'HP Spectre',
      category: 'Ultrabooks',
      description: 'The HP Spectre x360 convertible laptop dynamically adapts to you. Packing Intel Evo performance, a stunning HDR OLED screen, and a sleek gem-cut chassis, it defines premium productivity.',
      price: 1599.99,
      oldPrice: 1749.99,
      rating: 4.6,
      reviewsCount: 22,
      imageUrl: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800',
      images: [
        'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800',
        'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=800'
      ],
      specs: {
        'Processor': 'Intel Core Ultra 7 155H',
        'Memory': '16GB LPDDR5X',
        'Storage': '1TB PCIe Gen4 NVMe SSD',
        'Graphics': 'Intel Arc Graphics',
        'Display': '14" 2.8K OLED Touch 120Hz 360-degree flip',
        'Weight': '1.36 kg',
        'OS': 'Windows 11 Home',
        'Warranty': '1 Year HP Onsite Service',
      },
      storeId: 'store_nexus',
      storeName: 'Nexus Tech Store',
      isAvailable: false,
      isHotDeal: true,
      stockCount: 0,
    ),

    // Business
    const Laptop(
      id: 'laptop_lenovo_x1carbon',
      name: 'Lenovo ThinkPad X1 Carbon Gen 12',
      brand: 'Lenovo',
      category: 'Business Pro',
      description: 'The legendary ThinkPad X1 Carbon Gen 12 is the ultimate business notebook. Weighing just 1.09kg with military-grade durability, the iconic tactile keyboard, and dual-fans cooling system.',
      price: 1999.99,
      oldPrice: null,
      rating: 4.8,
      reviewsCount: 54,
      imageUrl: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800',
      images: [
        'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800',
        'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?w=800'
      ],
      specs: {
        'Processor': 'Intel Core Ultra 7 165U vPro',
        'Memory': '32GB LPDDR5X',
        'Storage': '1TB NVMe PCIe Gen4 Performance SSD',
        'Graphics': 'Intel Graphics',
        'Display': '14" WUXGA IPS Anti-Glare, 400 nits',
        'Weight': '1.09 kg',
        'OS': 'Windows 11 Pro',
        'Warranty': '3 Years Premier Support',
      },
      storeId: 'store_nexus',
      storeName: 'Nexus Tech Store',
      isAvailable: true,
      isHotDeal: false,
      stockCount: 10,
    ),
  ];

  // User Profile
  static UserProfile currentUser = const UserProfile(
    id: 'user_laura',
    email: 'laura.dev@voltluxe.com',
    name: 'Laura Croft',
    avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
    phoneNumber: '+1 (555) 902-3921',
    address: '42 Wallaby Way, Sydney, Australia',
    role: UserRole.customer,
  );

  // Mutable In-Memory lists
  static final List<CartItem> cartItems = [];
  static final List<String> wishlistIds = [];
  static final List<OrderModel> orders = _seedOrders();
  static final List<String> compareIds = [];

  // Review system
  static final List<dynamic> userReviews = []; // List<UserReview> — imported where used
  static final Set<String> reviewedOrderItems = {}; // 'orderId:itemId'
  static int loyaltyPoints = 2450;
  static final List<Map<String, dynamic>> pointsHistory = [
    {'activity': 'Welcome bonus', 'points': 200, 'date': DateTime.now().subtract(const Duration(days: 30)), 'isEarned': true},
    {'activity': 'First purchase reward', 'points': 150, 'date': DateTime.now().subtract(const Duration(days: 14)), 'isEarned': true},
    {'activity': 'Redeemed \$10 voucher', 'points': 150, 'date': DateTime.now().subtract(const Duration(days: 7)), 'isEarned': false},
  ];

  static List<OrderModel> _seedOrders() {
    // Pre-seed two delivered orders so the review reminder fires on first run
    final laptop1 = laptops[0];
    final laptop2 = laptops[2];
    return [
      OrderModel(
        id: 'ORD-DEMO001',
        items: [
          CartItem(id: 'ci_demo_1', laptop: laptop1, quantity: 1),
        ],
        subtotal: laptop1.price,
        shipping: 0,
        total: laptop1.price,
        paymentMethod: 'Credit Card',
        status: 'Delivered',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        address: '42 Wallaby Way, Sydney, Australia',
      ),
      OrderModel(
        id: 'ORD-DEMO002',
        items: [
          CartItem(id: 'ci_demo_2', laptop: laptop2, quantity: 1),
        ],
        subtotal: laptop2.price,
        shipping: 9.99,
        total: laptop2.price + 9.99,
        paymentMethod: 'PayPal',
        status: 'Delivered',
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
        address: '42 Wallaby Way, Sydney, Australia',
      ),
    ];
  }

  // Notifications
  static final List<Map<String, dynamic>> notifications = [
    {
      'id': 'noti_1',
      'title': 'Welcome to VoltLuxe!',
      'message': 'Explore certified multi-store laptops with special launch pricing.',
      'time': DateTime.now().subtract(const Duration(hours: 2)),
      'isRead': false,
    },
    {
      'id': 'noti_2',
      'title': '20% Off Coupon Active',
      'message': 'Your first-purchase discount code is active in your cart automatically.',
      'time': DateTime.now().subtract(const Duration(days: 1)),
      'isRead': true,
    }
  ];

  // Reviews mapping
  static final Map<String, List<Review>> laptopReviews = {
    'laptop_asus_rog1': [
      Review(
        id: 'rev_asus_1',
        userName: 'Alex Mercer',
        userAvatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100',
        rating: 5.0,
        content: 'This OLED screen is mind-blowing! Dual 240Hz refresh rate is incredibly smooth for gaming. Thermals are solid.',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        imageUrls: const ['https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=300'],
        isVerified: true,
        helpfulCount: 24,
      ),
      Review(
        id: 'rev_asus_2',
        userName: 'Sophia Chen',
        userAvatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
        rating: 4.5,
        content: 'Absolute beast for rendering and video editing. A bit heavy on the power brick, but the aluminum finish is premium.',
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 15,
      ),
      Review(
        id: 'rev_asus_3',
        userName: 'Dan K.',
        userAvatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
        rating: 4.0,
        content: 'Excellent performance, but speakers could have been slightly louder. Overall, worth the premium price tag.',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        imageUrls: const [],
        isVerified: false,
        helpfulCount: 3,
      ),
    ],
    'laptop_razer_blade16': [
      Review(
        id: 'rev_razer_1',
        userName: 'Marcus Aurelius',
        userAvatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
        rating: 5.0,
        content: 'The dual-mode screen works exactly as advertised! 4K for design work and FHD+ 240Hz for CS2. Best laptop I have ever owned.',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        imageUrls: const ['https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=300'],
        isVerified: true,
        helpfulCount: 32,
      ),
    ],
    'laptop_apple_mbp16': [
      Review(
        id: 'rev_apple_1',
        userName: 'Sarah Jenkins',
        userAvatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
        rating: 5.0,
        content: 'Battery life is magic. Lasts a full 14 hours of programming. The M3 Max compiled my project in seconds.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 45,
      ),
      Review(
        id: 'rev_apple_2',
        userName: 'Michael B.',
        userAvatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100',
        rating: 4.5,
        content: 'Stunning space black finish, doesn\'t capture fingerprints easily. Extremely fast. Docked 0.5 stars because it\'s so expensive.',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 18,
      ),
    ],
    'laptop_dell_xps15': [
      Review(
        id: 'rev_dell_1',
        userName: 'Emma Watson',
        userAvatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
        rating: 4.5,
        content: 'Beautiful infinity-edge display. Keyboard travel is perfect. Makes writing code a pleasure.',
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 9,
      ),
    ],
    'laptop_hp_spectre14': [
      Review(
        id: 'rev_hp_1',
        userName: 'Olivia Taylor',
        userAvatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
        rating: 4.8,
        content: 'The gem-cut chassis is absolutely stunning in person. Love using it in tablet mode with the stylus.',
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 12,
      ),
    ],
    'laptop_lenovo_x1carbon': [
      Review(
        id: 'rev_lenovo_1',
        userName: 'Robert Downey',
        userAvatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
        rating: 5.0,
        content: 'Best keyboard on a laptop, bar none. Incredibly light and durable. Battery life is solid.',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        imageUrls: const [],
        isVerified: true,
        helpfulCount: 22,
      ),
    ],
  };

  // Extended mock data for Admin and Seller Dashboards
  static final List<Map<String, dynamic>> coupons = [
    {
      'code': 'WELCOME20',
      'discount': 20.0,
      'type': 'percentage', // 'percentage' or 'fixed'
      'isActive': true,
      'expiryDate': DateTime.now().add(const Duration(days: 30)),
    },
    {
      'code': 'GAMER50',
      'discount': 50.0,
      'type': 'fixed',
      'isActive': true,
      'expiryDate': DateTime.now().add(const Duration(days: 10)),
    },
    {
      'code': 'CREATOR100',
      'discount': 100.0,
      'type': 'fixed',
      'isActive': false,
      'expiryDate': DateTime.now().subtract(const Duration(days: 2)),
    },
  ];

  static final Map<String, Map<String, dynamic>> storeDetails = {
    'store_alpha': {
      'status': 'Active',
      'email': 'contact@alphaelectronics.com',
      'phone': '+1 (555) 789-0123',
      'workingHours': '09:00 - 18:00',
      'coverUrl': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1200',
      'shippingFee': 15.0,
      'taxRate': 0.08,
    },
    'store_nexus': {
      'status': 'Active',
      'email': 'support@nexustech.com',
      'phone': '+44 20 7946 0958',
      'workingHours': '10:00 - 20:00',
      'coverUrl': 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=1200',
      'shippingFee': 0.0,
      'taxRate': 0.12,
    },
    'store_matrix': {
      'status': 'Active',
      'email': 'sales@matrixsystems.ae',
      'phone': '+971 4 398 7654',
      'workingHours': '09:00 - 22:00',
      'coverUrl': 'https://images.unsplash.com/photo-1618424181497-157f25b6ddd5?w=1200',
      'shippingFee': 25.0,
      'taxRate': 0.05,
    },
  };

  static final List<Map<String, dynamic>> pendingSellerRequests = [
    {
      'id': 'req_store_omega',
      'name': 'Omega Laptops',
      'description': 'Importer of custom refurbished and new enterprise business laptops.',
      'logoUrl': 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
      'location': 'Berlin, Germany',
      'email': 'info@omegalaptops.de',
      'phone': '+49 30 987654',
    },
    {
      'id': 'req_store_vertex',
      'name': 'Vertex Gaming Hub',
      'description': 'Authorized reseller of Razer, MSI, and high-performance gaming rigs.',
      'logoUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      'location': 'Tokyo, Japan',
      'email': 'support@vertexgaming.jp',
      'phone': '+81 3 5555 0199',
    }
  ];

  static final List<Map<String, dynamic>> customers = [
    {
      'id': 'cust_1',
      'name': 'John Doe',
      'email': 'john.doe@gmail.com',
      'avatarUrl': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
      'phone': '+1 (555) 123-4567',
      'status': 'Active',
      'address': '123 Pine St, Seattle, WA',
      'joinedAt': '2026-03-14',
    },
    {
      'id': 'cust_2',
      'name': 'Sarah Jenkins',
      'email': 'sarah.j@outlook.com',
      'avatarUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150',
      'phone': '+1 (555) 987-6543',
      'status': 'Active',
      'address': '742 Evergreen Terrace, Springfield',
      'joinedAt': '2026-04-10',
    },
    {
      'id': 'cust_3',
      'name': 'Emma Watson',
      'email': 'emma.w@gmail.com',
      'avatarUrl': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150',
      'phone': '+44 7911 123456',
      'status': 'Blocked',
      'address': '221B Baker St, London, UK',
      'joinedAt': '2026-05-02',
    },
    {
      'id': 'cust_4',
      'name': 'Alex Mercer',
      'email': 'alex.m@prototype.com',
      'avatarUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      'phone': '+1 (555) 321-7654',
      'status': 'Active',
      'address': 'Times Square, New York, NY',
      'joinedAt': '2026-05-28',
    }
  ];

  static final List<Map<String, dynamic>> recentActivities = [
    {
      'id': 'act_1',
      'message': 'New seller registration request from Vertex Gaming Hub',
      'time': '2026-07-12 10:45:00',
      'type': 'seller',
    },
    {
      'id': 'act_2',
      'message': 'Store "Alpha Electronics" updated product "MacBook Pro 16" M3 Max"',
      'time': '2026-07-12 09:12:00',
      'type': 'product',
    },
    {
      'id': 'act_3',
      'message': 'Order ORD-DEMO001 was delivered to Laura Croft',
      'time': '2026-07-11 18:30:00',
      'type': 'order',
    },
    {
      'id': 'act_4',
      'message': 'User Alex Mercer submitted a 5-star review for ASUS ROG Zephyrus G16',
      'time': '2026-07-09 14:20:00',
      'type': 'review',
    },
  ];

  static double platformTaxRate = 0.10;
  static double platformShippingFee = 15.0;
  static List<String> activePaymentMethods = ['Credit Card', 'PayPal', 'Apple Pay', 'Cash on Delivery'];
  static List<Map<String, dynamic>> adminAnnouncements = [];
  static Set<String> hiddenReviews = {};
  static Set<String> reportedReviews = {};
  static final Map<String, String> reviewReplies = {};
}
