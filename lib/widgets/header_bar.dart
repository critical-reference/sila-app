import 'package:flutter/material.dart';

class HeaderBar extends StatelessWidget {
  final void Function(String)? onMenuSelected;

  const HeaderBar({super.key, this.onMenuSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🟦 Logo and Title
          Row(
            children: [
              Image.asset(
                'assets/logo.png', // ensure this exists in assets
                height: 36,
              ),
              const SizedBox(width: 10),
              const Text(
                'S I L A',
                style: TextStyle(
                  color: Color(0xFFC16862),
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),

          // 🔽 Dropdown menu
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: Color(0xFFC16862)),
            onSelected: (value) {
              if (onMenuSelected != null) onMenuSelected!(value);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'home', child: Text('Home')),
              const PopupMenuItem(value: 'create', child: Text('Create Event')),
              //const PopupMenuItem(value: 'myEvents', child: Text('📅 My Events')),
              //const PopupMenuItem(value: 'profile', child: Text('👤 Profile')),
              //const PopupMenuItem(value: 'logout', child: Text('🚪 Logout')),
            ],
          ),
        ],
      ),
    );
  }
}
