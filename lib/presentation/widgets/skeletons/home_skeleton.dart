import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_theme.dart';
import 'banner_skeleton.dart';
import 'carousel_skeleton.dart';
import 'list_skeleton.dart';

class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppTheme.shimmerBase,
      highlightColor: AppTheme.shimmerHighlight,
      child: const SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            BannerSkeleton(),
            SizedBox(height: 48),
            CarouselSkeleton(),
            SizedBox(height: 48),
            CarouselSkeleton(),
            SizedBox(height: 48),
            ListSkeleton(),
            SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
