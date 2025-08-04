import 'package:flutter/material.dart';

import '../../../../generate/app_image_path.dart';

class AvPlayerLoading extends StatelessWidget {
  const AvPlayerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppImagePath.player_loading,
        width: 90,
        height: 90,
      ),
    );
  }
}
