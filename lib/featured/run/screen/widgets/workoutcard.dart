import 'package:flutter/material.dart';
import 'package:terrun/core/theme/apptext_style.dart';
// import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terrun/core/theme/color.dart';

class Workoutcard extends StatelessWidget {
  const Workoutcard({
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
    return Card(
      color: Colours.bottombackground,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 15),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  title,
                  style: AppTextStyles.headingSmall(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: onPressed,
                  icon: Icon(
                    Icons.arrow_forward_ios,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colours.primary,
                foregroundColor: Colors.black,
              ),
              child: Row(
                // crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow),
                  SizedBox(width: 5),
                  Text('Start', style: AppTextStyles.bodyLarge()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
