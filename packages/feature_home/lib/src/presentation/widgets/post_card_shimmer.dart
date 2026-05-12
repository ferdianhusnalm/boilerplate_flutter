import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class PostCardShimmer extends StatelessWidget {
  const PostCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ShimmerWidget(width: 32, height: 32, borderRadius: 16),
                const SizedBox(width: 8),
                ShimmerWidget(width: 80, height: 12, borderRadius: 6),
              ],
            ),
            const SizedBox(height: 12),
            ShimmerWidget(width: double.infinity, height: 16, borderRadius: 8),
            const SizedBox(height: 6),
            ShimmerWidget(width: 200, height: 14, borderRadius: 7),
            const SizedBox(height: 8),
            ShimmerWidget(width: double.infinity, height: 12, borderRadius: 6),
            const SizedBox(height: 4),
            ShimmerWidget(width: double.infinity, height: 12, borderRadius: 6),
            const SizedBox(height: 4),
            ShimmerWidget(width: 160, height: 12, borderRadius: 6),
          ],
        ),
      ),
    );
  }
}
