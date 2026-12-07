import 'package:flutter/material.dart';
import 'login_page.dart';
import 'todo_page.dart';
import 'movies_page.dart';

class HomePage extends StatefulWidget {
  final String email;
  const HomePage({super.key, required this.email});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 1; // 0 = To-do, 1 = Movies

  void _select(int i) {
    setState(() => _index = i);
    Navigator.pop(context); // close drawer
  }

  @override
  Widget build(BuildContext context) {
    final pages = [const TodoPage(), const MoviesPage()];
    final titles = ['To do list', 'Movies App'];

    return Scaffold(
      appBar: AppBar(title: Text(titles[_index])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text('Salaheddine Janati'),
              accountEmail: Text(widget.email),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 36),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.checklist),
              title: const Text('To do list'),
              selected: _index == 0,
              onTap: () => _select(0),
            ),
            ListTile(
              leading: const Icon(Icons.movie),
              title: const Text('Movies'),
              selected: _index == 1,
              onTap: () => _select(1),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              ),
            ),
          ],
        ),
      ),
      body: pages[_index],
    );
  }
}