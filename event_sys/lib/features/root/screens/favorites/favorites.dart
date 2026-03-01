import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/not_found/not_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: EAppBar(
        title: Text("Favorites"),
      ),
      body: ENotFoundWidget(
        icon: IconsaxPlusLinear.heart_slash,
        message: "You have no favorites yet",
      )
    );
  }
}