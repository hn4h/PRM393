// Lab 2 – Dart Essentials Practice Lab
// Student: [Your Name]
// All 5 exercises below

void main() async {
  // Gọi tất cả các bài tập
  exercise1();
  print('\n');
  
  exercise2();
  print('\n');
  
  exercise3();
  print('\n');
  
  exercise4();
  print('\n');
  
  await exercise5(); // async function
}

// ============================
// Exercise 1 – Basic Syntax & Data Types
// ============================
void exercise1() {
  print('=== Exercise 1: Basic Syntax & Data Types ===');
  
  // Khai báo các biến với các kiểu dữ liệu cơ bản
  int age = 25;
  double height = 1.75;
  String name = "Dart Student";
  bool isStudent = true;

  // In ra sử dụng string interpolation
  print("Name: $name, Age: $age");
  print("Height: ${height}m, Is Student: $isStudent");
  print("Next year age will be: ${age + 1}");
}

// ============================
// Exercise 2 – Collections & Operators
// ============================
void exercise2() {
  print('=== Exercise 2: Collections & Operators ===');
  
  // List - Danh sách các số nguyên
  List<int> numbers = [10, 20, 30, 40, 50];
  print("List: $numbers");
  
  // Arithmetic operators
  int sum = numbers[0] + numbers[1];
  int diff = numbers[4] - numbers[0];
  print("Sum of first two: $sum, Difference: $diff");
  
  // Comparison operators
  bool isEqual = numbers[0] == 10;
  bool isGreater = numbers[4] > numbers[0];
  print("Is first element 10? $isEqual");
  print("Is last > first? $isGreater");
  
  // Logical operators
  bool result = isEqual && isGreater;
  print("Both conditions true? $result");
  
  // Ternary operator
  String status = numbers.length > 3 ? "Long list" : "Short list";
  print("List status: $status");
  
  // Set - Tập hợp các giá trị duy nhất
  Set<String> fruits = {'Apple', 'Banana', 'Orange'};
  fruits.add('Mango');
  fruits.add('Apple'); // Duplicate - sẽ không được thêm vào
  print("Set of fruits: $fruits");
  
  // Map - Cặp key-value
  Map<String, int> scores = {
    'Math': 90,
    'Physics': 85,
    'Chemistry': 88
  };
  print("Scores: $scores");
  print("Math score: ${scores['Math']}");
  
  // Thêm và xóa trong Map
  scores['Biology'] = 92;
  scores.remove('Physics');
  print("Updated scores: $scores");
}

// ============================
// Exercise 3 – Control Flow & Functions
// ============================
void exercise3() {
  print('=== Exercise 3: Control Flow & Functions ===');
  
  // If/else - Kiểm tra điểm số
  int score = 85;
  if (score >= 90) {
    print("Grade: A (Excellent)");
  } else if (score >= 80) {
    print("Grade: B (Good)");
  } else if (score >= 70) {
    print("Grade: C (Average)");
  } else {
    print("Grade: F (Fail)");
  }
  
  // Switch case - Kiểm tra ngày trong tuần
  int dayNumber = 3;
  switch (dayNumber) {
    case 1:
      print("Day: Monday");
      break;
    case 2:
      print("Day: Tuesday");
      break;
    case 3:
      print("Day: Wednesday");
      break;
    case 4:
      print("Day: Thursday");
      break;
    case 5:
      print("Day: Friday");
      break;
    default:
      print("Day: Weekend");
  }
  
  // For loop
  print("For loop (0 to 4):");
  for (int i = 0; i < 5; i++) {
    print("  Iteration: $i");
  }
  
  // For-in loop
  List<String> colors = ['Red', 'Green', 'Blue'];
  print("For-in loop:");
  for (var color in colors) {
    print("  Color: $color");
  }
  
  // forEach method
  print("forEach loop:");
  colors.forEach((color) {
    print("  Color: $color");
  });
  
  // Normal function
  int result1 = addNumbers(10, 20);
  print("Normal function result: $result1");
  
  // Arrow function
  int result2 = multiply(5, 6);
  print("Arrow function result: $result2");
}

// Normal function
int addNumbers(int a, int b) {
  return a + b;
}

// Arrow function
int multiply(int a, int b) => a * b;

// ============================
// Exercise 4 – Intro to OOP
// ============================
void exercise4() {
  print('=== Exercise 4: Intro to OOP ===');
  
  // Tạo đối tượng từ constructor mặc định
  Car car1 = Car('Toyota', 2020);
  car1.displayInfo();
  
  // Tạo đối tượng từ named constructor
  Car car2 = Car.withModel('Honda', 2022, 'Civic');
  car2.displayInfo();
  
  // Tạo đối tượng ElectricCar (kế thừa từ Car)
  ElectricCar tesla = ElectricCar('Tesla', 2023, 100);
  tesla.displayInfo(); // Method bị override
  tesla.charge();
}

// Class Car với property và method
class Car {
  String brand;
  int year;
  String? model; // Nullable property
  
  // Constructor mặc định
  Car(this.brand, this.year);
  
  // Named constructor
  Car.withModel(this.brand, this.year, this.model);
  
  // Method
  void displayInfo() {
    if (model != null) {
      print("Car: $brand $model ($year)");
    } else {
      print("Car: $brand ($year)");
    }
  }
}

// Subclass ElectricCar kế thừa từ Car
class ElectricCar extends Car {
  int batteryCapacity; // kWh
  
  // Constructor
  ElectricCar(String brand, int year, this.batteryCapacity) 
      : super(brand, year);
  
  // Override method từ class cha
  @override
  void displayInfo() {
    print("Electric Car: $brand ($year) - Battery: ${batteryCapacity}kWh");
  }
  
  // Method riêng của ElectricCar
  void charge() {
    print("Charging $brand...");
  }
}

// ============================
// Exercise 5 – Async, Future, Null Safety & Streams
// ============================
Future<void> exercise5() async {
  print('=== Exercise 5: Async, Future, Null Safety & Streams ===');
  
  // Async/await với Future
  print("Fetching data...");
  String data = await fetchData();
  print("Data received: $data");
  
  // Null safety operators
  String? nullableString;
  String? anotherString = "Hello";
  
  // ?. (null-aware operator)
  print("Length of nullableString: ${nullableString?.length}");
  
  // ?? (null coalescing operator)
  String result = nullableString ?? "Default value";
  print("Result with ?? operator: $result");
  
  // ! (null assertion operator) - chỉ dùng khi chắc chắn không null
  print("Length of anotherString: ${anotherString!.length}");
  
  // Stream - Luồng dữ liệu bất đồng bộ
  print("\nListening to stream of numbers:");
  await for (int value in numberStream()) {
    print("  Received from stream: $value");
  }
  
  print("All exercises completed!");
}

// Async function trả về Future
Future<String> fetchData() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 2));
  return "User data from server";
}

// Stream function - phát ra các số từ 1 đến 5
Stream<int> numberStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i; // Phát ra giá trị
  }
}


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyApp1 extends StatelessWidget {
  const MyApp1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter +=2;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
