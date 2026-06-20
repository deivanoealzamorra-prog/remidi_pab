import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../models/article_model.dart';
import '../widgets/news_card.dart';

import 'detail_screen.dart';
import 'favorite_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  List<Article> articles = [];

  ApiService api = ApiService();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    articles = await api.getArticles();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    List pages = [
      buildHome(),
      const FavoriteScreen(),
      const NotificationScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,

        backgroundColor: Colors.white,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        showUnselectedLabels: true,

        type: BottomNavigationBarType.fixed,

        elevation: 20,

        onTap: (i) {
          setState(() {
            index = i;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notification",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        title: const Text("SpaceNews"),
      ),

      body: articles.isEmpty
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, i) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(
                          article: articles[i],
                        ),
                      ),
                    );
                  },
                  child: NewsCard(
                    article: articles[i],
                  ),
                );
              },
            ),
    );
  }
}