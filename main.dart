import 'package:flutter/material.dart';

void main() {
  runApp(MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WelcomeScreen(),
    );
  }
}

// 🔹 Screen 1: Welcome Screen
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Welcome to My Profile',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, padding: EdgeInsets.all(12)),
                child: const Text(
                  'View Profile',
                  style: TextStyle(color: Colors.blueAccent, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 Screen 2: Profile Screen
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/profile.jpg'),
          ),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'Muzamil Khan',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text('Flutter Developer',
                style: TextStyle(color: Colors.grey, fontSize: 16)),
          ),
          const SizedBox(height: 10),
          const Text(
            'I love building beautiful and useful Flutter apps that make life easier!',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 3,
            child: Column(
              children: const [
                ListTile(
                    leading: Icon(Icons.email, color: Colors.blue),
                    title: Text('muzamilkhandurani430@gmail.come')),
                ListTile(
                    leading: Icon(Icons.phone, color: Colors.blue),
                    title: Text('+92 3554466920')),
                ListTile(
                    leading: Icon(Icons.location_on, color: Colors.blue),
                    title: Text('gilgit, pakistan')),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.link)),
              IconButton(onPressed: () {}, icon: Icon(Icons.code)),
              IconButton(onPressed: () {}, icon: Icon(Icons.alternate_email)),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.info_outline),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AboutMeScreen()),
          );
        },
      ),
    );
  }
}

// 🔹 Screen 3: About Me Screen
class AboutMeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Me')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('🎓 Education',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text('BS Computer Science - University of Lahore'),
          const SizedBox(height: 20),
          const Text('💡 Skills',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Flutter')),
              Chip(label: Text('Dart')),
              Chip(label: Text('Firebase')),
            ],
          ),
          const SizedBox(height: 20),
          const Text('🎯 Hobbies',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text('Coding, Reading, Football, Traveling'),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to Profile'),
          ),
        ],
      ),
    );
  }
}
