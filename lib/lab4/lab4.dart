// Lab 4 – Flutter UI Fundamentals
// Student: [Your Name]
// Date: January 26, 2026

import 'package:flutter/material.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 4 - Flutter UI Fundamentals',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainMenuScreen(),
    );
  }
}

// ============================================
// Main Menu Screen - Navigation to Exercises
// ============================================

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 - Flutter UI Fundamentals'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Choose an Exercise',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildMenuCard(
            context,
            'Exercise 1',
            'Core Widgets Demo',
            'Text, Image, Icon, Card, ListTile',
            Icons.widgets,
            Colors.blue,
            const CoreWidgetsDemo(),
          ),
          _buildMenuCard(
            context,
            'Exercise 2',
            'Input Controls Demo',
            'Slider, Switch, RadioListTile, DatePicker',
            Icons.tune,
            Colors.green,
            const InputControlsDemo(),
          ),
          _buildMenuCard(
            context,
            'Exercise 3',
            'Layout Basics Demo',
            'Column, Row, Padding, ListView',
            Icons.view_quilt,
            Colors.orange,
            const LayoutBasicsDemo(),
          ),
          _buildMenuCard(
            context,
            'Exercise 4',
            'App Structure Demo',
            'Scaffold, AppBar, FAB, Theme',
            Icons.architecture,
            Colors.purple,
            const AppStructureDemo(),
          ),
          _buildMenuCard(
            context,
            'Exercise 5',
            'Debug & Fix Demo',
            'Common UI Errors & Solutions',
            Icons.bug_report,
            Colors.red,
            const DebugFixDemo(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    String description,
    IconData icon,
    Color color,
    Widget destination,
  ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// Exercise 1 – Core Widgets Demo
// ============================================
// Goal: Demonstrate Text, Image, Icon, Card, ListTile

class CoreWidgetsDemo extends StatelessWidget {
  const CoreWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 1: Core Widgets'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Text Widget
            const Text(
              'Welcome to Flutter UI!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This is a demo of core Flutter widgets',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // 2. Icon Widget
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 32),
                const SizedBox(width: 8),
                const Icon(Icons.favorite, color: Colors.red, size: 32),
                const SizedBox(width: 8),
                const Icon(Icons.thumb_up, color: Colors.blue, size: 32),
                const SizedBox(width: 8),
                const Icon(Icons.share, color: Colors.green, size: 32),
              ],
            ),
            const SizedBox(height: 24),

            // 3. Image Widget (Network)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://picsum.photos/400/200',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.error, size: 64, color: Colors.red),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // 4. Card with ListTile
            const Text(
              'Featured Items',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            
            Card(
              elevation: 4,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: const Text('John Doe'),
                subtitle: const Text('Flutter Developer'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('John Doe tapped!')),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            
            Card(
              elevation: 4,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.code, color: Colors.white),
                ),
                title: const Text('Dart Programming'),
                subtitle: const Text('Learn Dart fundamentals'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Dart Programming tapped!')),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            
            Card(
              elevation: 4,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.mobile_friendly, color: Colors.white),
                ),
                title: const Text('Mobile Development'),
                subtitle: const Text('Build beautiful apps'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Mobile Development tapped!')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// Exercise 2 – Input Controls Demo
// ============================================
// Goal: Interactive UI with Slider, Switch, RadioListTile, DatePicker

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  // State variables
  double _sliderValue = 50;
  bool _switchValue = false;
  String _selectedOption = 'Option 1';
  DateTime? _selectedDate;

  // Show Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2: Input Controls'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Text(
              'Interactive Input Controls',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // 1. Slider
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Slider Value: ${_sliderValue.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      divisions: 100,
                      label: _sliderValue.toStringAsFixed(0),
                      onChanged: (value) {
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 2. Switch
            Card(
              child: SwitchListTile(
                title: const Text('Enable Notifications'),
                subtitle: Text(_switchValue ? 'Enabled' : 'Disabled'),
                value: _switchValue,
                onChanged: (value) {
                  setState(() {
                    _switchValue = value;
                  });
                },
                secondary: Icon(
                  _switchValue ? Icons.notifications_active : Icons.notifications_off,
                  color: _switchValue ? Colors.green : Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 3. RadioListTile Group
            const Text(
              'Choose an option:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  RadioListTile<String>(
                    title: const Text('Option 1'),
                    subtitle: const Text('First choice'),
                    value: 'Option 1',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Option 2'),
                    subtitle: const Text('Second choice'),
                    value: 'Option 2',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Option 3'),
                    subtitle: const Text('Third choice'),
                    value: 'Option 3',
                    groupValue: _selectedOption,
                    onChanged: (value) {
                      setState(() {
                        _selectedOption = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. DatePicker Button
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selected Date:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedDate == null
                          ? 'No date selected'
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () => _selectDate(context),
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Pick Date'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Summary Display
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📋 Current Values:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text('🎚️ Slider: ${_sliderValue.toStringAsFixed(0)}'),
                  Text('🔔 Notifications: ${_switchValue ? "ON" : "OFF"}'),
                  Text('⚫ Selected: $_selectedOption'),
                  Text(
                    '📅 Date: ${_selectedDate == null ? "Not set" : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}"}',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// Exercise 3 – Layout Basics Demo
// ============================================
// Goal: Column, Row, Padding, ListView

class LayoutBasicsDemo extends StatelessWidget {
  const LayoutBasicsDemo({super.key});

  final List<String> movies = const [
    'The Shawshank Redemption',
    'The Godfather',
    'The Dark Knight',
    'Pulp Fiction',
    'Forrest Gump',
    'Inception',
    'The Matrix',
    'Interstellar',
    'Fight Club',
    'The Lord of the Rings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3: Layout Basics'),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.orange.withOpacity(0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Movie List App',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Popular movies of all time',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),

          // Stats Row with Padding
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('Movies', '${movies.length}', Icons.movie),
                _buildStatCard('Rating', '8.5', Icons.star),
                _buildStatCard('Views', '1.2M', Icons.visibility),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(),
          ),

          // Section Title
          const Padding(
            padding: EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Top Movies',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // ListView.builder with Expanded
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(movies[index]),
                    subtitle: Text('Rating: ${8.0 + (index * 0.1)}'),
                    trailing: const Icon(Icons.play_circle_filled, color: Colors.orange),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Playing ${movies[index]}')),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 32, color: Colors.orange),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// Exercise 4 – App Structure Demo
// ============================================
// Goal: Scaffold, AppBar, FAB, Theme

class AppStructureDemo extends StatefulWidget {
  const AppStructureDemo({super.key});

  @override
  State<AppStructureDemo> createState() => _AppStructureDemoState();
}

class _AppStructureDemoState extends State<AppStructureDemo> {
  bool _isDarkMode = false;
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        // AppBar
        appBar: AppBar(
          title: const Text('Exercise 4: App Structure'),
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Search pressed')),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings pressed')),
                );
              },
            ),
          ],
        ),

        // Body
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  size: 80,
                  color: Colors.purple,
                ),
                const SizedBox(height: 24),
                Text(
                  _isDarkMode ? 'Dark Mode' : 'Light Mode',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Counter: $_counter',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                SwitchListTile(
                  title: const Text('Enable Dark Mode'),
                  subtitle: Text(_isDarkMode ? 'Dark theme active' : 'Light theme active'),
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                  },
                  secondary: Icon(
                    _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ),
        ),

        // FloatingActionButton
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _counter++;
            });
          },
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),

        // Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          currentIndex: 0,
          onTap: (index) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Tab $index tapped')),
            );
          },
        ),
      ),
    );
  }
}

// ============================================
// Exercise 5 – Debug & Fix Demo
// ============================================
// Goal: Common UI Errors & Solutions

class DebugFixDemo extends StatefulWidget {
  const DebugFixDemo({super.key});

  @override
  State<DebugFixDemo> createState() => _DebugFixDemoState();
}

class _DebugFixDemoState extends State<DebugFixDemo> {
  int _selectedProblem = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5: Debug & Fix'),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          // Problem Selector
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.red.withOpacity(0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select a Common UI Problem:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('ListView in Column'),
                      selected: _selectedProblem == 0,
                      onSelected: (selected) {
                        setState(() {
                          _selectedProblem = 0;
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('Overflow Error'),
                      selected: _selectedProblem == 1,
                      onSelected: (selected) {
                        setState(() {
                          _selectedProblem = 1;
                        });
                      },
                    ),
                    ChoiceChip(
                      label: const Text('State Update'),
                      selected: _selectedProblem == 2,
                      onSelected: (selected) {
                        setState(() {
                          _selectedProblem = 2;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Problem Display
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _buildProblemSolution(_selectedProblem),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProblemSolution(int problemIndex) {
    switch (problemIndex) {
      case 0:
        return _buildListViewProblem();
      case 1:
        return _buildOverflowProblem();
      case 2:
        return _buildStateUpdateProblem();
      default:
        return const SizedBox();
    }
  }

  // Problem 1: ListView inside Column
  Widget _buildListViewProblem() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProblemCard(
          '❌ Problem 1: ListView inside Column',
          'ListView has infinite height, Column cannot determine size',
          '''
// WRONG CODE:
Column(
  children: [
    Text('Header'),
    ListView.builder(...), // Error!
  ],
)''',
        ),
        const SizedBox(height: 16),
        _buildSolutionCard(
          '✅ Solution: Wrap ListView with Expanded',
          '''
// CORRECT CODE:
Column(
  children: [
    Text('Header'),
    Expanded(
      child: ListView.builder(...), // Fixed!
    ),
  ],
)''',
        ),
        const SizedBox(height: 16),
        _buildDemoCard('Live Demo:', _buildListViewDemo()),
      ],
    );
  }

  Widget _buildListViewDemo() {
    return SizedBox(
      height: 300,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.blue.withOpacity(0.1),
            child: const Text(
              'Header',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('Item ${index + 1}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Problem 2: Overflow Error
  Widget _buildOverflowProblem() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProblemCard(
          '❌ Problem 2: Overflow Error',
          'Content exceeds screen size causing yellow/black stripes',
          '''
// WRONG CODE:
Column(
  children: [
    Container(height: 200),
    Container(height: 300),
    Container(height: 400),
    // Screen overflow!
  ],
)''',
        ),
        const SizedBox(height: 16),
        _buildSolutionCard(
          '✅ Solution: Use SingleChildScrollView',
          '''
// CORRECT CODE:
SingleChildScrollView(
  child: Column(
    children: [
      Container(height: 200),
      Container(height: 300),
      Container(height: 400),
      // Now scrollable!
    ],
  ),
)''',
        ),
        const SizedBox(height: 16),
        _buildDemoCard(
          'Live Demo (scroll me):',
          Column(
            children: List.generate(
              5,
              (index) => Container(
                height: 100,
                margin: const EdgeInsets.only(bottom: 8),
                color: Colors.primaries[index % Colors.primaries.length]
                    .withOpacity(0.3),
                child: Center(
                  child: Text(
                    'Block ${index + 1}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Problem 3: State Update Issue
  Widget _buildStateUpdateProblem() {
    return _StateUpdateExample();
  }

  Widget _buildProblemCard(String title, String description, String code) {
    return Card(
      color: Colors.red.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSolutionCard(String title, String code) {
    return Card(
      color: Colors.green.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDemoCard(String title, Widget demo) {
    return Card(
      color: Colors.blue.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            demo,
          ],
        ),
      ),
    );
  }
}

// State Update Example Widget
class _StateUpdateExample extends StatefulWidget {
  @override
  State<_StateUpdateExample> createState() => _StateUpdateExampleState();
}

class _StateUpdateExampleState extends State<_StateUpdateExample> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.red.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '❌ Problem 3: State Not Updating',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('UI doesn\'t update when data changes'),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '''// WRONG CODE:
void increment() {
  counter++; // UI won't update!
}''',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.green.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '✅ Solution: Use setState()',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '''// CORRECT CODE:
void increment() {
  setState(() {
    counter++; // UI updates!
  });
}''',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: Colors.blue.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Live Demo:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  '$_counter',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _counter++;
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Increment (with setState)'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
