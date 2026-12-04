import 'package:flutter/material.dart';
import 'package:terrun/core/theme/apptext_style.dart';
import 'package:terrun/core/theme/color.dart';

class Profilecard extends StatelessWidget {
  const Profilecard({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 0, 25, 15),
      child: Container(
        padding: EdgeInsets.fromLTRB(25, 10, 5, 10),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colours.bottombackground,

          border: Border.all(width: 1, color: Colours.bottombackground),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.grey.shade800,
              ),
              child: Icon(icon, color: Colours.primary, size: 18),
            ),
            SizedBox(width: 20),
            Text(
              title,
              style: AppTextStyles.bodyLarge().copyWith(
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Spacer(),
            IconButton(
              color: Colors.white,
              onPressed: onPressed,
              iconSize: 18,
              icon: const Icon(Icons.arrow_forward_ios),
            ),
          ],
        ),
      ),
    );
  }
}
