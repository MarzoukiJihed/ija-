
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/features/root/screens/event/widgets/event_user.dart';
import 'package:event_sys/models/user.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/sizes.dart';

class InterestedUsersScreen extends StatelessWidget {
  const InterestedUsersScreen({
    this.appBarTitle,
    this.users = const [],
    super.key
  });

  final String? appBarTitle;
  final List<User> users;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: EAppBar(
        showBackArrow: true,
        title: Text(appBarTitle ?? ""),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(ESizes.defaultSpace),
          child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    prefixIcon: Icon(Iconsax.search_normal),
                    hintText: "Looking for someone?",
                  ),
                ),
                SizedBox(height: ESizes.spaceBtwItems),

                Container(
                  padding: const EdgeInsets.all(0),
                  child: EListView(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      return EUserTile(
                        isOrganizer: false,
                        user: users[index],
                      );
                    },
                  ),
                ),
              ],
            ),
        ),
      )
    );
  }
}