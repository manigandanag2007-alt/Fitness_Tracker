import 'package:fitness_app/data/side_menu_data.dart';
import 'package:flutter/material.dart';

// Global variable to persist selected index
int selectedSideMenuIndex = 0;

class SideMenuWidget extends StatefulWidget {
  const SideMenuWidget({super.key});

  @override
  State<SideMenuWidget> createState() => _SideMenuWidgetState();
}

class _SideMenuWidgetState extends State<SideMenuWidget> {
  @override
  Widget build(BuildContext context) {
    final data = SideMenuData();

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: ListView.builder(
        itemCount: data.menu.length,
        itemBuilder: (context, index) => buildMenuEntry(data, index),
      ),
    );
  }

  Widget buildMenuEntry(SideMenuData data, int index) {
    final isSelected = selectedSideMenuIndex == index;

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(6.0),
        ),
        color: isSelected ? Colors.green : Colors.transparent,
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            selectedSideMenuIndex = index;
          });

          // Example: Navigate to a specific page based on index or title
          switch (data.menu[index].title) {
            case 'Dashboard':
              Navigator.pushReplacementNamed(context, '/dashboard');
              break;
            case 'Profile':
              Navigator.pushReplacementNamed(context, '/profile');
              break;
            case 'Exercise':
              Navigator.pushReplacementNamed(context, '/exercise');
              break;
            case 'Settings':
              Navigator.pushReplacementNamed(context, '/settings');
              break;
            case 'History':
              Navigator.pushReplacementNamed(context, '/history');
              break;
            case 'SignOut':
              Navigator.pushReplacementNamed(context, '/login');
              break;
            default:
              break;
          }
        },
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 20),
              child: Icon(
                data.menu[index].icon,
                color: isSelected ? Colors.black : Colors.white70,
              ),
            ),
            Text(
              data.menu[index].title,
              style: TextStyle(
                fontSize: 18,
                color: isSelected ? Colors.black : Colors.white70,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            )
          ],
        ),
      ),
    );
  }
}
