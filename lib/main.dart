import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Course App',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const StudentCourseApp(),
    );
  }
}

class StudentCourseApp extends StatefulWidget {
  const StudentCourseApp({super.key});

  @override
  State<StudentCourseApp> createState() => _StudentCourseAppState();
}

class _StudentCourseAppState extends State<StudentCourseApp> {
  int _selectedIndex = 0;
  final TextEditingController _nameController = TextEditingController();
  String _greeting = "Enter your name above";
  int _fabCounter = 0;

  // د کورسونو لیست
  final List<Map<String, String>> _courses = const [
    {'name': 'Flutter Basics', 'icon': '📱', 'duration': '2 weeks'},
    {'name': 'Dart Programming', 'icon': '🎯', 'duration': '3 weeks'},
    {'name': 'UI/UX Design', 'icon': '🎨', 'duration': '4 weeks'},
    {'name': 'State Management', 'icon': '⚙️', 'duration': '2 weeks'},
    {'name': 'Firebase Integration', 'icon': '🔥', 'duration': '3 weeks'},
    {'name': 'API Integration', 'icon': '🌐', 'duration': '2 weeks'},
    {'name': 'Animations', 'icon': '✨', 'duration': '2 weeks'},
    {'name': 'Testing & Debugging', 'icon': '🧪', 'duration': '2 weeks'},
  ];

  // د کټګوریو لیست
  final List<Map<String, dynamic>> _categories = const [
    {'name': 'Programming', 'icon': Icons.code, 'color': Colors.blue},
    {'name': 'Design', 'icon': Icons.design_services, 'color': Colors.purple},
    {'name': 'Database', 'icon': Icons.storage, 'color': Colors.green},
    {'name': 'Cloud', 'icon': Icons.cloud, 'color': Colors.cyan},
    {'name': 'AI/ML', 'icon': Icons.psychology, 'color': Colors.orange},
    {'name': 'Security', 'icon': Icons.security, 'color': Colors.red},
  ];

  void _updateGreeting() {
    setState(() {
      if (_nameController.text.trim().isEmpty) {
        _greeting = "Please enter your name!";
      } else {
        _greeting =
            "Hello, ${_nameController.text.trim()}! Welcome to Student Course App 🎓";
      }
    });
  }

  void _incrementFabCounter() {
    setState(() {
      _fabCounter++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Course idea added! Total ideas: $_fabCounter'),
        backgroundColor: Colors.indigo,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _onDrawerItemTapped(String itemName) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$itemName selected'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // ==================== د Home ټب ====================
  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Welcome Card with Container, SizedBox, ClipRRect, RichText
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Colors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(Icons.school, size: 50, color: Colors.white),
                  const SizedBox(height: 16),
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Welcome to ',
                          style: TextStyle(fontSize: 22, color: Colors.white70),
                        ),
                        TextSpan(
                          text: 'Student\n',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: 'Course ',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                        TextSpan(
                          text: 'App',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Learn Flutter with modern UI',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Quick Stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  Icons.book,
                  'Courses',
                  '${_courses.length}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  Icons.category,
                  'Categories',
                  '${_categories.length}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  Icons.emoji_events,
                  'Ideas',
                  '$_fabCounter',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Categories GridView
          const Text(
            '📚 Course Categories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: _categories[index]['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _categories[index]['color'],
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _categories[index]['icon'],
                      size: 32,
                      color: _categories[index]['color'],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _categories[index]['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _categories[index]['color'],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: Colors.indigo),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // ==================== د Courses ټب ====================
  Widget _buildCoursesTab() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _courses.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo.shade100,
                    child: Text(
                      _courses[index]['icon']!,
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                  title: Text(
                    _courses[index]['name']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('⏱️ ${_courses[index]['duration']!}'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Enroll',
                      style: TextStyle(
                        color: Colors.indigo,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Enrolled in ${_courses[index]['name']}!',
                        ),
                        duration: const Duration(milliseconds: 800),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ==================== د Profile ټب ====================
  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.indigo, Colors.indigoAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Column(
              children: [
                Icon(Icons.person, size: 70, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  'Student Profile',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Student Name',
              hintText: 'Enter your full name',
              prefixIcon: const Icon(
                Icons.person_outline,
                color: Colors.indigo,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Colors.indigo, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _updateGreeting,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text('Show Greeting', style: TextStyle(fontSize: 16)),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _greeting,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== د Drawer مینو ====================
  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.purple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const DrawerHeader(
              margin: EdgeInsets.zero,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.school, size: 40, color: Colors.indigo),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Student Course App',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    'Learn Flutter Easily',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard, color: Colors.indigo),
            title: const Text('Dashboard'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _onDrawerItemTapped('Dashboard'),
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.indigo),
            title: const Text('Settings'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _onDrawerItemTapped('Settings'),
          ),
          ListTile(
            leading: const Icon(Icons.help, color: Colors.indigo),
            title: const Text('Help'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _onDrawerItemTapped('Help'),
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.indigo),
            title: const Text('About'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _onDrawerItemTapped('About'),
          ),
          const Spacer(),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              _onDrawerItemTapped('Logout');
              _fabCounter = 0;
              _nameController.clear();
              setState(() {
                _greeting = "Enter your name above";
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildHomeTab(),
      _buildCoursesTab(),
      _buildProfileTab(),
    ];

    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        title: const Text(
          'Student Course App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search feature coming soon!')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementFabCounter,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
