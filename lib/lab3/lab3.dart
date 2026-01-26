// Lab 3 – Advanced Dart Practice Exercises
// Student: [Your Name]
// Date: January 26, 2026

import 'dart:async';
import 'dart:convert';

void main() async {
  print('=== LAB 3: ADVANCED DART PRACTICE ===\n');
  
  // Exercise 1
  await exercise1();
  
  // Exercise 2
  await exercise2();
  
  // Exercise 3
  exercise3();
  
  // Wait a bit for microtask to complete
  await Future.delayed(Duration(milliseconds: 100));
  
  // Exercise 4
  await exercise4();
  
  // Exercise 5
  exercise5();
}

// ============================================
// Exercise 1 – Product Model & Repository
// ============================================
// Goal: Understand Futures and Streams

class Product {
  final int id;
  final String name;
  final double price;

  Product({required this.id, required this.name, required this.price});

  @override
  String toString() => 'Product(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';
}

class ProductRepository {
  // Danh sách sản phẩm
  final List<Product> _products = [
    Product(id: 1, name: 'Laptop', price: 999.99),
    Product(id: 2, name: 'Mouse', price: 29.99),
    Product(id: 3, name: 'Keyboard', price: 79.99),
  ];

  // StreamController để phát sản phẩm mới
  final StreamController<Product> _newProductController = 
      StreamController<Product>.broadcast();

  // Future: Lấy tất cả sản phẩm
  Future<List<Product>> getAll() async {
    // Giả lập delay từ API
    await Future.delayed(Duration(milliseconds: 500));
    return _products;
  }

  // Stream: Theo dõi sản phẩm được thêm mới
  Stream<Product> liveAdded() {
    return _newProductController.stream;
  }

  // Thêm sản phẩm mới và phát qua stream
  void addProduct(Product product) {
    _products.add(product);
    _newProductController.add(product);
  }

  // Đóng stream khi không dùng nữa
  void dispose() {
    _newProductController.close();
  }
}

Future<void> exercise1() async {
  print('--- Exercise 1: Product Model & Repository ---');
  
  ProductRepository repo = ProductRepository();

  // 1. Lấy tất cả sản phẩm bằng Future
  print('Fetching all products...');
  List<Product> products = await repo.getAll();
  print('Products loaded:');
  for (var product in products) {
    print('  $product');
  }

  // 2. Lắng nghe sản phẩm mới qua Stream
  print('\nListening for new products...');
  repo.liveAdded().listen((product) {
    print('  🆕 New product added: $product');
  });

  // 3. Thêm sản phẩm mới
  await Future.delayed(Duration(milliseconds: 200));
  repo.addProduct(Product(id: 4, name: 'Monitor', price: 299.99));
  
  await Future.delayed(Duration(milliseconds: 200));
  repo.addProduct(Product(id: 5, name: 'Webcam', price: 89.99));

  // Chờ để stream hoàn tất
  await Future.delayed(Duration(milliseconds: 300));
  repo.dispose();
  
  print('\n');
}

// ============================================
// Exercise 2 – User Repository with JSON
// ============================================
// Goal: Practice JSON serialization / deserialization

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  // Constructor từ JSON Map
  User.fromJson(Map<String, dynamic> json)
      : name = json['name'],
        email = json['email'];

  // Convert User sang JSON Map
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
    };
  }

  @override
  String toString() => 'User(name: $name, email: $email)';
}

class UserRepository {
  // Giả lập API response JSON
  Future<String> fetchUsersJson() async {
    await Future.delayed(Duration(milliseconds: 500));
    return '''
    [
      {"name": "Alice", "email": "alice@example.com"},
      {"name": "Bob", "email": "bob@example.com"},
      {"name": "Charlie", "email": "charlie@example.com"}
    ]
    ''';
  }

  // Parse JSON và trả về List<User>
  Future<List<User>> getUsers() async {
    String jsonString = await fetchUsersJson();
    List<dynamic> jsonList = jsonDecode(jsonString);
    
    // Convert từng JSON object thành User
    List<User> users = jsonList.map((json) => User.fromJson(json)).toList();
    return users;
  }
}

Future<void> exercise2() async {
  print('--- Exercise 2: User Repository with JSON ---');
  
  UserRepository repo = UserRepository();

  print('Fetching users from API...');
  List<User> users = await repo.getUsers();
  
  print('Users loaded:');
  for (var user in users) {
    print('  $user');
  }
  
  print('\n');
}

// ============================================
// Exercise 3 – Async + Microtask Debugging
// ============================================
// Goal: Differentiate microtask and event queues

void exercise3() {
  print('--- Exercise 3: Async + Microtask Debugging ---');
  print('Understanding Event Loop & Microtask Queue\n');

  print('1. Main code starts');

  // Future: Đi vào Event Queue
  Future(() {
    print('4. Future in Event Queue');
  });

  // Microtask: Đi vào Microtask Queue (ưu tiên cao hơn)
  scheduleMicrotask(() {
    print('3. Microtask executed');
  });

  print('2. Main code ends');

  // Giải thích:
  // - Main code chạy trước (1, 2)
  // - Microtask Queue được xử lý trước Event Queue (3)
  // - Cuối cùng Event Queue (4)
  
  print('\n✅ Explanation:');
  print('  Microtasks run BEFORE event queue callbacks.');
  print('  Order: Main code → Microtask Queue → Event Queue\n');
}

// ============================================
// Exercise 4 – Stream Transformation
// ============================================
// Goal: Use functional stream operators

Future<void> exercise4() async {
  print('--- Exercise 4: Stream Transformation ---');

  // Tạo stream từ 1 đến 5
  Stream<int> numberStream = Stream.fromIterable([1, 2, 3, 4, 5]);

  print('Original stream: 1, 2, 3, 4, 5');

  // Transform 1: map() - Bình phương các số
  print('\nTransform 1: Square each number (map)');
  Stream<int> squaredStream = numberStream.map((n) => n * n);
  
  await for (var value in squaredStream) {
    print('  $value (squared)');
  }

  // Transform 2: where() - Lọc số chẵn
  print('\nTransform 2: Filter even numbers (where)');
  Stream<int> evenStream = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8])
      .where((n) => n % 2 == 0);
  
  await for (var value in evenStream) {
    print('  $value (even)');
  }

  // Combine: map() + where()
  print('\nCombine: Square then filter even');
  Stream<int> combinedStream = Stream.fromIterable([1, 2, 3, 4, 5])
      .map((n) => n * n)
      .where((n) => n % 2 == 0);
  
  await for (var value in combinedStream) {
    print('  $value');
  }

  print('\n');
}

// ============================================
// Exercise 5 – Factory Constructors & Cache
// ============================================
// Goal: Show how factory constructors implement caching

class Settings {
  final String theme;
  final String language;

  // Singleton instance (cached)
  static Settings? _instance;

  // Private constructor
  Settings._internal({this.theme = 'light', this.language = 'en'});

  // Factory constructor - trả về singleton instance
  factory Settings({String? theme, String? language}) {
    // Nếu chưa có instance, tạo mới
    _instance ??= Settings._internal(
      theme: theme ?? 'light',
      language: language ?? 'en',
    );
    return _instance!;
  }

  @override
  String toString() => 'Settings(theme: $theme, language: $language)';
}

// Cache với factory constructor
class Cache<T> {
  final Map<String, T> _cache = {};

  // Factory pattern with caching
  factory Cache() {
    return Cache._internal();
  }

  Cache._internal();

  T? get(String key) => _cache[key];

  void set(String key, T value) {
    _cache[key] = value;
  }

  bool has(String key) => _cache.containsKey(key);

  @override
  String toString() => 'Cache(${_cache.length} items)';
}

void exercise5() {
  print('--- Exercise 5: Factory Constructors & Cache ---');

  // Test Singleton pattern
  print('Testing Singleton Pattern:');
  Settings settings1 = Settings();
  Settings settings2 = Settings();

  print('  settings1: $settings1');
  print('  settings2: $settings2');
  print('  Are they identical? ${identical(settings1, settings2)}');
  print('  ✅ Both reference the same object (Singleton)\n');

  // Test Cache factory
  print('Testing Cache Factory:');
  Cache<String> cache = Cache<String>();
  
  cache.set('user', 'Alice');
  cache.set('token', 'abc123xyz');
  
  print('  Cache contains: $cache');
  print('  Get "user": ${cache.get('user')}');
  print('  Has "token"? ${cache.has('token')}');
  print('  Has "password"? ${cache.has('password')}');
  
  print('\n');
}
