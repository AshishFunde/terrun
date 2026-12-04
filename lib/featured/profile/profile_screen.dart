import 'package:flutter/material.dart';
import 'package:terrun/core/theme/apptext_style.dart';
import 'package:terrun/core/theme/color.dart';
import 'package:terrun/core/theme/image_string.dart';
import 'package:terrun/featured/profile/widget/distance_widget.dart';
import 'package:terrun/featured/profile/widget/profile_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.wholebackground,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    border: Border.all(color: Colours.primary),
                  ),
                  child: Image.asset(Images.logo, fit: BoxFit.fill),
                ),
                SizedBox(height: 5),
                Text(
                  'Ashish Funde',
                  style: AppTextStyles.headingMedium().copyWith(
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Runner',
                  style: AppTextStyles.headingSmall(
                    fontSize: 15,
                    fontcolor: Colors.grey,
                  ),
                ),

                SizedBox(height: 10),
                DistanceWidget(),
                SizedBox(height: 20),
                Profilecard(
                  icon: Icons.hexagon_outlined,
                  title: 'My Territories',
                  onPressed: () {},
                ),
                Profilecard(
                  icon: Icons.emoji_events_outlined,
                  title: 'Achivements',
                  onPressed: () {},
                ),
                Profilecard(
                  icon: Icons.access_time,
                  title: 'Run History',
                  onPressed: () {},
                ),
                Profilecard(
                  icon: Icons.bookmark_border,
                  title: 'Saved Routes',
                  onPressed: () {},
                ),
                Profilecard(
                  icon: Icons.image_outlined,
                  title: 'Photos & Conquest',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
