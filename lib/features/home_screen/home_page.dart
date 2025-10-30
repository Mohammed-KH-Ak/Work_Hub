import 'package:flutter/material.dart';
import 'package:work_hub/features/auth/screens/login.dart';
import 'package:work_hub/features/home_screen/AboutUs.dart';
import 'package:work_hub/features/home_screen/ContactUs.dart';
import 'package:work_hub/features/home_screen/PrivacyPage.dart';
import 'package:work_hub/features/home_screen/AdsPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  void _openBottomDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height * 0.6,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                // Header of the drawer
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: Offset(2, 4),
                      ),
                    ],
                    color: Colors.cyan,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Menu',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: <Widget>[
                      ListTile(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const AboutUsPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.help_outline_rounded),
                        ),
                        title: const Text('About Us'),
                      ),
                      ListTile(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const ContactUsPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.phone),
                        ),
                        title: const Text('Contact Us'),
                      ),
                      ListTile(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const PrivacyPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.shield_outlined),
                        ),
                        title: const Text(
                          'Privacy Policy and Terms of Service',
                        ),
                      ),
                      ListTile(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const AdsPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.campaign),
                        ),
                        title: const Text('Services Ads'),
                      ),
                      ListTile(
                        leading: IconButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const Login(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.logout),
                        ),
                        title: const Text('Log Out'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }

  late TabController tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(() {
      setState(() {
        _currentIndex = tabController.index;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          shadowColor: Colors.black,
          elevation: 30.0,
          backgroundColor: Colors.cyanAccent,
          centerTitle: true,
          title: const Text(
            'WorkHub',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => _openBottomDrawer(context),
          ),
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: [
            Column(children: [Text('Home Content')]),
            Column(children: [Text('Business Content')]),
            Column(children: [Text('Save Content')]),
            Column(children: [Text('Person Content')]),
          ],
        ),
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            backgroundColor: const Color.fromARGB(255, 166, 5, 13),
            selectedItemColor: const Color.fromARGB(185, 2, 0, 0),
            unselectedItemColor: const Color.fromARGB(185, 2, 0, 0),
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
                tabController.index = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                backgroundColor: Colors.cyanAccent,
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work_outline),
                backgroundColor: Colors.cyanAccent,
                label: 'Jobs',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_outlined),
                backgroundColor: Colors.cyanAccent,
                label: 'Save',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                backgroundColor: Colors.cyanAccent,
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
