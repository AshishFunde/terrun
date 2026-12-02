import 'package:flutter/material.dart';
import 'package:terrun/core/theme/apptext_style.dart';
import 'package:terrun/core/theme/color.dart';
import 'package:terrun/core/theme/sized.dart';
import 'package:terrun/featured/run/screen/widgets/workout_list.dart';
import 'package:terrun/featured/run/screen/widgets/workoutcard.dart';

class Runscreen extends StatelessWidget {
  const Runscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colours.wholebackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colours.bottombackground,
                  borderRadius: BorderRadius.circular(5),
                ),
                padding: EdgeInsets.only(left: 10, top: 20, bottom: 20),

                width: double.infinity,

                child: Text(
                  'Workout',
                  style: AppTextStyles.headingMedium(
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),

              const SizedBox(height: Sizes.spaceMd),

              ListView.builder(
                padding: EdgeInsets.only(left: 10, right: 10),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  return Workoutcard(
                    icon: workouts[index]['icon'],
                    title: workouts[index]['title'],
                    onPressed: workouts[index]['onPressed'],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
