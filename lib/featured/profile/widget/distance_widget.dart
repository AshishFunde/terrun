import 'package:flutter/material.dart';
import 'package:terrun/core/theme/apptext_style.dart';
import 'package:terrun/core/theme/color.dart';

class DistanceWidget extends StatelessWidget {
  const DistanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
      child: Container(
        padding: EdgeInsets.fromLTRB(25, 20, 25, 20),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colours.bottombackground,
          border: Border.all(width: 1, color: Colors.grey.shade700),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '312.3',
                            style: AppTextStyles.headingSmall(),
                          ),
                          TextSpan(
                            text: 'km',
                            style: AppTextStyles.bodySmall(
                              fontColor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(
                  'Distance',
                  style: AppTextStyles.bodySmall(fontColor: Colors.grey),
                ),
              ],
            ),
            VerticleDIvider(),

            Column(
              children: [
                Text('32', style: AppTextStyles.headingSmall()),
                Text(
                  'Runs',
                  style: AppTextStyles.bodySmall(fontColor: Colors.grey),
                ),
              ],
            ),
            VerticleDIvider(),

            Column(
              children: [
                Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '312.3',
                            style: AppTextStyles.headingSmall(),
                          ),
                          TextSpan(
                            text: 'km',
                            style: AppTextStyles.bodySmall(
                              fontColor: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Text(
                  'Territory',
                  style: AppTextStyles.bodySmall(fontColor: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VerticleDIvider extends StatelessWidget {
  const VerticleDIvider({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: VerticalDivider(
        color: Colors.grey.shade700,
        thickness: 1,
        width: 20,
      ),
    );
  }
}
