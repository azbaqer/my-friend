import 'package:flutter/material.dart';

import 'models/friend_profile.dart';
import 'screens/chat_screen.dart';
import 'screens/companion_selection_screen.dart';

void main() {
  runApp(const MyFriendApp());
}

class MyFriendApp extends StatelessWidget {
  const MyFriendApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Friend',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F12),
        primaryColor: const Color(0xFF6C63FF),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6C63FF),
          secondary: Color(0xFF8E86FF),
          surface: Color(0xFF18181C),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F0F12),
          elevation: 0,
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      home: const AppBootstrapper(),
    );
  }
}

class AppBootstrapper extends StatefulWidget {
  const AppBootstrapper({super.key});

  @override
  State<AppBootstrapper> createState() => _AppBootstrapperState();
}

class _AppBootstrapperState extends State<AppBootstrapper> {
  FriendProfile? selectedFriend;
  bool isLoading = false;

  late final List<FriendProfile> companions = [
    const FriendProfile(
      id: 'adam',
      name: 'Adam',
      tagline: 'Confident, caring, and always here for you.',
      description:
      'Adam is designed to feel like a real companion. He listens, responds warmly, and stays emotionally present in every conversation.',
      previewImage: 'assets/characters/adam/idle.png',
      backgroundImage: 'assets/characters/adam/chat_bg.png',
      accentColor: Color(0xFF4A90E2),
      isPremium: false,
    ),
    const FriendProfile(
      id: 'eve',
      name: 'Eve',
      tagline: 'Sweet, elegant, and emotionally intelligent.',
      description:
      'Eve is warm, expressive, and deeply engaging. She is built to create a realistic feeling of comfort, closeness, and connection.',
      previewImage: 'assets/characters/eve/idle.png',
      backgroundImage: 'assets/characters/eve/chat_bg.png',
      accentColor: Color(0xFFFF6FAE),
      isPremium: false,
    ),
  ];

  void _selectCompanion(FriendProfile friend) {
    setState(() {
      selectedFriend = friend;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (selectedFriend == null) {
      return CompanionSelectionScreen(
        companions: companions,
        onSelect: _selectCompanion,
      );
    }

    return ChatScreen(
      friend: selectedFriend!,
      onBackToSelection: () {},
    );
  }
}
