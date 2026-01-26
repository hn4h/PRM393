import 'dart:async';

/// ----------------------------------------------------------------------------
/// EXERCISE 4: INTRO TO OOP
/// Classes definition (Must be outside of main or other functions)
/// ----------------------------------------------------------------------------

class Car {
  String brand;

  // Standard constructor
  Car(this.brand);

  // Named constructor
  Car.fromFactory(this.brand);

  void drive() {
    print('Car $brand is moving.');
  }
}

class ElectricCar extends Car {
  double batteryLevel;

  ElectricCar(String brand, this.batteryLevel) : super(brand);

  // Overriding method
  @override
  void drive() {
    print('Electric Car $brand is driving silently. Battery: ${batteryLevel}%');
  }
}

/// ----------------------------------------------------------------------------
/// MAIN FUNCTION
/// ----------------------------------------------------------------------------

void main() async {
  print('=== LAB 2 - DART ESSENTIALS ===\n');

  // Exercise 1: Basic Syntax & Data Types
  runExercise1();

  // Exercise 2: Collections & Operators
  runExercise2();

  // Exercise 3: Control Flow & Functions
  runExercise3();

  // Exercise 4: Intro to OOP
  runExercise4();

  // Exercise 5: Async, Future, Null Safety & Streams
  await runExercise5();

  print('\n=== ALL EXERCISES COMPLETED ===');
}

/// ----------------------------------------------------------------------------
/// EXERCISE IMPLEMENTATIONS
/// ----------------------------------------------------------------------------

void runExercise1() {
  print('--- Exercise 1: Basic Syntax & Data Types ---');
  
  // Declare variables using core types
  int age = 21;
  double gpa = 3.85;
  String name = "Alex";
  bool isStudent = true;

  // Use string interpolation to show values
  print("Student: $name");
  print("Age: $age | GPA: $gpa");
  print("Status: ${isStudent ? 'Active Student' : 'Alumni'}"); 
  print("");
}

void runExercise2() {
  print('--- Exercise 2: Collections & Operators ---');

  // 1. List of integers
  List<int> numbers = [10, 20, 30, 40];
  
  // Use arithmetic & comparison operators
  numbers.add(50); // add()
  numbers.remove(20); // remove()
  
  int sum = numbers[0] + numbers[1]; // Indexing and (+) operator
  bool isLarge = sum > 30; // Comparison (>) operator
  bool checkLogic = isLarge && numbers.isNotEmpty; // Logical (&&) operator

  print("List after modification: $numbers");
  print("Sum of first two: $sum");
  print("Logic Check (Sum > 30 && NotEmpty): $checkLogic");

  // 2. Set (Unique values)
  Set<String> uniqueColors = {"Red", "Blue", "Green", "Red"}; 
  print("Set (Unique colors): $uniqueColors");

  // 3. Map (Key-Value)
  Map<String, String> capitals = {
    "Vietnam": "Hanoi",
    "USA": "Washington D.C.",
    "Japan": "Tokyo"
  };
  print("Capital of Vietnam: ${capitals['Vietnam']}"); // Map access
  print("");
}

void runExercise3() {
  print('--- Exercise 3: Control Flow & Functions ---');

  // 1. If/Else block
  double score = 8.5;
  if (score >= 9.0) {
    print("Grade: Excellent");
  } else if (score >= 7.0) {
    print("Grade: Good");
  } else {
    print("Grade: Average");
  }

  // 2. Switch case
  int day = 3;
  switch (day) {
    case 2: print("Monday"); break;
    case 3: print("Tuesday"); break;
    default: print("Other day");
  }

  // 3. Loops
  List<String> fruits = ["Apple", "Banana", "Cherry"];
  
  // Standard For
  print("For Loop:");
  for (int i = 0; i < fruits.length; i++) {
    print("- ${fruits[i]}");
  }

  // For-in
  print("For-in Loop:");
  for (var fruit in fruits) {
    print("- $fruit");
  }

  // ForEach
  print("ForEach:");
  fruits.forEach((f) => print("- $f"));

  // 4. Functions (Normal vs Arrow)
  double normalAdd(double a, double b) {
    return a + b;
  }
  double arrowMultiply(double a, double b) => a * b;

  print("Normal Func (Add): ${normalAdd(5, 3)}");
  print("Arrow Func (Multiply): ${arrowMultiply(5, 3)}");
  print("");
}

void runExercise4() {
  print('--- Exercise 4: Intro to OOP ---');

  // Instantiate object
  Car myCar = Car("Toyota");
  myCar.drive();

  // Named constructor
  Car factoryCar = Car.fromFactory("Ford");
  factoryCar.drive();

  // Subclass instantiation
  ElectricCar myTesla = ElectricCar("Tesla", 88.5);
  myTesla.drive(); // Calls the overridden method
  print("");
}

Future<void> runExercise5() async {
  print('--- Exercise 5: Async, Future, Null Safety & Streams ---');

  // 1. Null Safety
  String? nullableString; // can be null
  
  // ?? Operator (Default value)
  print("User: ${nullableString ?? 'Guest'}");

  nullableString = "Dart User";
  
  // ! Operator (Force unwrap - use carefully)
  if (nullableString != null) {
    print("User Length: ${nullableString!.length}");
  }

  // 2. Async/Await & Future
  print("Loading data...");
  await simulateNetworkRequest(); // Waits for completion

  // 3. Streams
  print("Stream started:");
  Stream<int> numStream = countStream(3);
  await for (int val in numStream) {
    print("Stream value: $val");
  }
}

// --- Helper functions for Exercise 5 ---

Future<void> simulateNetworkRequest() async {
  // Simulate 1 second delay
  await Future.delayed(Duration(seconds: 1));
  print("Data loaded successfully!");
}

Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    yield i; // Emits values one by one
  }
}