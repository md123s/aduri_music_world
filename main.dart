import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'live_page.dart';
import 'media.dart';

void main() => runApp(const LiveApp());

const onAir = Color(0xFFFF3B5C);

class LiveApp extends StatelessWidget {
  const LiveApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'আদুরী মিউজিক ওয়ার্ল্ড',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: onAir, brightness: Brightness.dark),
          scaffoldBackgroundColor: const Color(0xFF1B1024),
          inputDecorationTheme: const InputDecorationTheme(
              filled: true, border: OutlineInputBorder()),
        ),
        home: const Shell(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _liveId = TextEditingController();
  // Demo only: use your signed-in user's ID in production.
  final _userId = 'user_${Random().nextInt(1000000)}';

  @override
  void dispose() {
    _name.dispose();
    _liveId.dispose();
    super.dispose();
  }

  void _join(bool isHost) {
    if (!_form.currentState!.validate()) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LivePage(
          liveId: _liveId.text,
          userId: _userId,
          userName: _name.text.trim(),
          isHost: isHost,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 48),
              const Icon(Icons.sensors, size: 56, color: onAir),
              const SizedBox(height: 16),
              const Text('আদুরী মিউজিক ওয়ার্ল্ড',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
              const SizedBox(height: 32),
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'আপনার নাম'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'আপনার নাম লিখুন' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _liveId,
                decoration: const InputDecoration(labelText: 'লাইভ আইডি (ইংরেজি অক্ষর বা সংখ্যা)'),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9_]')),
                ],
                validator: (v) =>
                    v == null || v.isEmpty ? 'লাইভ আইডি লিখুন' : null,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () => _join(true),
                style: FilledButton.styleFrom(
                    backgroundColor: onAir,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(54)),
                icon: const Icon(Icons.videocam),
                label: const Text('লাইভ শুরু করুন'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _join(false),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(54)),
                icon: const Icon(Icons.play_arrow),
                label: const Text('লাইভ দেখুন'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: _tab, children: const [
          MediaList(title: 'ভিডিও', items: videos, icon: Icons.movie),
          MediaList(title: 'গান', items: songs, icon: Icons.music_note),
          HomePage(),
        ]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.movie), label: 'ভিডিও'),
            NavigationDestination(icon: Icon(Icons.music_note), label: 'গান'),
            NavigationDestination(icon: Icon(Icons.sensors), label: 'লাইভ'),
          ],
        ),
      );
}
