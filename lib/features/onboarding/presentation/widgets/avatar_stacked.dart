import 'package:flutter/material.dart';

class StackedAvatars extends StatelessWidget {
  const StackedAvatars({
    super.key,
    required this.imageUrls,
    required this.avatarSize,
    required this.overlap,
  });

  final List<String> imageUrls;
  final double avatarSize;
  final double overlap;

  double _calculateTotalWidth() {
    /// Calculate total width based on number of avatars and overlap
    return (imageUrls.length + 1) * (avatarSize * (1 - overlap));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: avatarSize,
      width: _calculateTotalWidth(),
      child: Stack(
        children: [
          ...List.generate(
            imageUrls.length,
            (index) {
              return Positioned(
                  left: index * (avatarSize * (1 - overlap)),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: CircleAvatar(
                      radius: (avatarSize / 2) - 2,
                      backgroundImage: AssetImage(imageUrls[index]),
                    ),
                  ));
            },
          ),
        ],
      ),
    );
  }
}
