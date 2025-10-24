import 'package:flutter/material.dart';

class GenderSelector extends StatelessWidget {
  final String? gender;
  final Function(String) onGenderSelected;

  const GenderSelector({
    super.key,
    required this.gender,
    required this.onGenderSelected,
  });


@override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _genderBox(
          label: "Pria",
          icon: Icons.male,
          color: Colors.blue,
          isSelected: gender == "pria",
          onTap: () => onGenderSelected("pria"),
        ),
        const SizedBox(width: 20),
        _genderBox(
          label: "Wanita",
          icon: Icons.female,
          color: Colors.pink,
          isSelected: gender == "wanita",
          onTap: () => onGenderSelected("wanita"),
        ),
      ],
    );
  }

  Widget _genderBox({
    required String label,
    required IconData icon,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.3) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade400,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}