import 'package:flutter/material.dart';

class CustomNavigationBar extends StatelessWidget {
  final String currentRoute;

  const CustomNavigationBar({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF8B5CF6),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(context, 'Accueil', '/', Icons.home),
          _buildNavItem(context, 'Articles', '/articles', Icons.book),
          _buildNavItem(context, 'Inscription', '/inscription', Icons.person_add),
          _buildNavItem(context, 'Connexion', '/connexion', Icons.login),
        ],
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, String title, String route, IconData icon) {
    bool isActive = currentRoute == route;
    return GestureDetector(
      onTap: () {
        if (currentRoute != route) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFFF59E0B) : Colors.white,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: isActive ? const Color(0xFFF59E0B) : Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}