import 'package:event_sys/common/widgets/profile/simple_profile_picture.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/features/personalization/screens/profile/settings.dart';
import 'package:event_sys/features/root/screens/event/create_new_event_screen.dart';
import 'package:event_sys/features/root/screens/favorites/favorites.dart';
import 'package:event_sys/features/root/screens/tickets/ticket_list.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'features/root/screens/home/home.dart';
import 'utils/constants/colors.dart';
import 'utils/helpers/helper_functions.dart';

class ENavigationMenu extends StatelessWidget {
  const ENavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    Get.delete<NavigationController>();
    final NavigationController controller = Get.put(NavigationController());
    final dark = EHelperFunctions.isDarkMode(context);
  
    return Scaffold(
      //extendBody: true,
      bottomNavigationBar: Obx(
        () => NavigationBarTheme(
          data: NavigationBarThemeData(
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
            shadowColor: EColors.black,
            height: 60,
            elevation: 0,
            iconTheme: WidgetStateProperty.all(
              IconThemeData(
                size: 30,
              ),
            ),
            indicatorColor: Colors.transparent,
            backgroundColor: dark ? Colors.black : Colors.white,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: NavigationBar(
              selectedIndex: controller.selectedIndex.value,
              onDestinationSelected: (index) {
                controller.setSelectedIndex(index);
              },
              destinations: [
                NavigationDestination(icon: Icon(controller.selectedIndex.value == 0 ? IconsaxPlusBold.home : IconsaxPlusLinear.home, color: controller.getColor(0, context),), label: ''),
                NavigationDestination(icon: Icon(controller.selectedIndex.value == 1 ? IconsaxPlusBold.heart : IconsaxPlusLinear.heart, color: controller.getColor(1, context),), label: ''),
                NavigationDestination(icon: GestureDetector(
                  onTapDown: (_) {
                    HapticFeedback.vibrate();
                  },
                  onTapUp: (_) {
                    controller.setSelectedIndex(2);
                    HapticFeedback.vibrate();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: EColors.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Iconsax.add, color: Colors.white,),
                  ),
                ), label: ''),
                NavigationDestination(icon: Icon(controller.selectedIndex.value == 3 ? IconsaxPlusBold.ticket : IconsaxPlusLinear.ticket, color: controller.getColor(3, context),), label: ''),
                NavigationDestination(
                  icon: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: controller.selectedIndex.value == 4 ? EColors.linearGradient : null,
                      border: Border.all(
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: CircleAvatar(
                        radius: ESizes.iconSm,
                        backgroundColor: dark ? Colors.black : Colors.white,
                          child: EUserProfileImageHandlerWidget(
                            imageUrl: Get.find<UserController>().me.value?.profilePicture,
                            radius: ESizes.iconSm - 2,
                          ),
                      ),
                    ),
                  ),
                  label: ''
                ),              ]
            ),
          ),
        ),
      ),
      body:  Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
          child: controller.screens[controller.selectedIndex.value],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  static const String _storageKey = 'selectedScreenIndex';

  late final List<Widget> screens;

  @override
  void onInit() {
    super.onInit();
    _loadSelectedIndex();
  }

  NavigationController() {
    screens = [
      HomeScreen(),
      FavoritesScreen(),
      CreateNewEventScreen(),
      TicketListScreen(),
      UserProfileScreen(),
    ];
  }

  Future<void> _loadSelectedIndex() async {
    final prefs = await SharedPreferences.getInstance();
    final storedIndex = prefs.getInt(_storageKey);
    if (storedIndex != null) {
      selectedIndex.value = storedIndex;
    }
  }

  Future<void> setSelectedIndex(int index) async {
    selectedIndex.value = index;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_storageKey, index);
  }

  Color getColor(int index, BuildContext context) {
    if (index == selectedIndex.value) {
      return EColors.primary;
    } else {
      return Colors.grey;
    }
  }
}