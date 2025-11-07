import 'package:assignment_8club/features/experience_selection/data/model/experience_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class ExperienceCard extends StatelessWidget {
  final Experience experience;
  final bool isSelected;
  final VoidCallback onTap;
  final int index;

  const ExperienceCard({
    super.key,
    required this.experience,
    required this.isSelected,
    required this.onTap,
    required this.index,
  });

  // Calculate rotation angle based on index: -3, 3, 0, -3, 3, 0...
  double _getRotationAngle() {
    switch (index % 3) {
      case 0:
        return -3.0; // First card: -3 degrees
      case 1:
        return 3.0; // Second card: 3 degrees
      case 2:
        return 0.0; // Third card: 0 degrees
      default:
        return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stampGraphic =
        experience.imageUrl; // Using image_url as the full stamp graphic
    final rotationAngle = _getRotationAngle();

    return GestureDetector(
      onTap: onTap,
      child: Transform.rotate(
        angle: rotationAngle * (math.pi / 180), // Convert degrees to radians
        child: Container(
          width: 96,
          height: 96,
          margin: const EdgeInsets.only(right: 12),
          // decoration: BoxDecoration(
          //   borderRadius: BorderRadius.circular(8),
          //   border: Border.all(color: stampBorderColor, width: 2.5),
          // ),
          child: ClipRRect(
            // borderRadius: BorderRadius.circular(5),
            child: ColorFiltered(
              // "unselected state should have a grayscale version"
              colorFilter: isSelected
                  ? const ColorFilter.mode(Colors.transparent, BlendMode.dst)
                  : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
              child: CachedNetworkImage(
                imageUrl: stampGraphic,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: Colors.grey[100]),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
