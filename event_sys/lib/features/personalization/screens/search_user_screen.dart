
import 'package:event_sys/common/widgets/appbar/appbar.dart';
import 'package:event_sys/features/root/screens/event/widgets/event_user.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../controllers/user_controller.dart';
import '../../../models/user.dart';
import '../../root/controllers/search_controller.dart';

class ESearchUserScreen extends StatelessWidget {
  const ESearchUserScreen({super.key, this.users});
  
  final List<User>? users;

  @override
  Widget build(BuildContext context) {
    
    final searchController = Get.find<ESearchController>();
    final userController = Get.find<UserController>();
    
    if (users == null) {
      userController.getUsers();
    } else {
      userController.users.value = users!.toList();
    }
    
    return Obx(() {
      return GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          
          appBar: EAppBar(
            showBackArrow: true,
            
              title: SizedBox(
                height: 40,
                child: TextFormField(
                  controller: searchController.searchFieldController,
                  onChanged: (value) {
                    searchController.searchInput.value = value;
                    userController.filterUsers(value);
                  },
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(0),
                    hintText: 'Search',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchController.searchInput.value.isNotEmpty ? GestureDetector(
                      onTap: () => searchController.clearSearch(),
                      child: Icon(IconsaxPlusBold.close_circle)
                    ): null,
                    focusedBorder: const OutlineInputBorder().copyWith(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              )
          ),
          body: Padding(
            padding: const EdgeInsets.all(ESizes.defaultSpace),
            child: ListView.separated(
              itemCount: searchController.searchInput.value.isEmpty ? userController.users.length : userController.filteredUsers.length,
              itemBuilder: (context, index) => EUserTile(
                user: searchController.searchInput.value.isEmpty ? userController.users[index] : userController.filteredUsers[index],
              ),
              separatorBuilder: (context, index) => SizedBox(height: ESizes.spaceBtwItems,),
              
            ),
          )
        ),
      );
      }
    );
  }
}

