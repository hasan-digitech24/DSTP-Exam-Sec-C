
import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const Color primaryColor = Color(0xff6554C0);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xffEAE9F0),
          ),
        ),
      ),
      child: Row(
        children: [

          // Home
          _navItem(
            icon: Icons.home_outlined,
            label: 'Home',
            index: 0,
          ),

          // Saved
          _navItem(
            icon: Icons.bookmark_border,
            label: 'Saved',
            index: 1,
          ),

          // Profile
          _navItem(
            icon: Icons.person_outline,
            label: 'Profile',
            index: 2,
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xffF0EDFF)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                icon,
                size: 21,
                color: isSelected
                    ? primaryColor
                    : const Color(0xff85849B),
              ),
            ),

            const SizedBox(height: 2),

            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected
                    ? FontWeight.w500
                    : FontWeight.w400,
                color: isSelected
                    ? primaryColor
                    : const Color(0xff85849B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
