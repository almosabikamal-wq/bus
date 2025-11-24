import 'package:flutter/material.dart';
import 'package:zol_app/homepage.dart';
import 'package:zol_app/bookings.dart';
import 'package:zol_app/profile.dart';

class BaseLayout extends StatelessWidget {
  final Widget body;
  final int selectedIndex;
  final Function(int) onTabTapped;

  BaseLayout({
    super.key,
    required this.body,
    required this.selectedIndex,
    required this.onTabTapped,
  });

  final List<Map<String, String>> notifications = [
    {
      "title": "Trip Confirmed",
      "subtitle": "Your trip to Taiz is confirmed",
      "time": "10:00 AM",
    },
    {
      "title": "Trip Cancelled",
      "subtitle": "Your trip to Aden is cancelled",
      "time": "Yesterday",
    },
    {
      "title": "New Trip",
      "subtitle": "New trip available to Hadramout",
      "time": "Today",
    },
    {
      "title": "Reminder",
      "subtitle": "Trip to Sana'a tomorrow",
      "time": "08:00 AM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ---------------------  APP BAR  ---------------------
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 2,
        shadowColor: Colors.deepPurpleAccent,

        // العنوان يكون في اليسار
        title: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Zol App",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Container(
                    height: 400,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Notifications",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Expanded(
                          child: ListView(
                            children: notifications.map((n) {
                              return Card(
                                elevation: 3,
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.notifications_active,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                  title: Text(
                                    n["title"]!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(n["subtitle"]!),
                                  trailing: Text(
                                    n["time"]!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  onTap: () => Navigator.pop(context),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "Close",
                              style: TextStyle(color: Colors.deepPurpleAccent),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),

      // ---------------------  PAGE BODY  ---------------------
      body: body,

      // -----------------  BOTTOM NAVIGATION BAR  -----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepPurpleAccent,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index != selectedIndex) {
            Widget page;

            if (index == 0) {
              page = HomePage();
            } else if (index == 1) {
              page = BookingsPage();
            } else {
              page = ProfilePage();
            }

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
          }

          onTabTapped(index);
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "Bookings",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
