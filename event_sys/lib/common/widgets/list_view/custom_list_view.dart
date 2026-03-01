import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';

class EListView extends StatelessWidget {
  const EListView({
    super.key, 
    required this.itemCount, 
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
  });
  final int itemCount;
  final Widget? Function(BuildContext, int) itemBuilder;
  final Axis scrollDirection;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      separatorBuilder: (_, __) => SizedBox(
        height: scrollDirection == Axis.vertical ? ESizes.spaceBtwItems : 0,
        width: scrollDirection == Axis.vertical ? 0 : ESizes.spaceBtwItems,
      ),
      itemBuilder: itemBuilder,
    );
  }
}