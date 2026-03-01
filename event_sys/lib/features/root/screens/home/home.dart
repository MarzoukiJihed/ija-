

import 'package:event_sys/common/widgets/not_found/not_found_widget.dart';
import 'package:event_sys/features/root/screens/event/event_search_screen.dart';
import 'package:event_sys/navigation_menu.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../common/widgets/appbar/home_appbar.dart';
import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/filtering_buttons/event_filtering_button.dart';
import '../../../../common/widgets/section_heading/section_header.dart';
import '../../../../controllers/event_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/filter_buttons_controller.dart';
import 'widgets/event_info_container.dart';
import 'widgets/event_info_grid_tile.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(FilterButtonsController());

  final EventController eventController = Get.put(EventController());

  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);


    eventController.loadEvents();

    eventController.getCategories();

    final List<String> filters = ['All', ...eventController.categories];
    
    return  Scaffold(

      appBar: EHomeAppBar(),
      
      body: Obx(() {
        if (eventController.events.isNotEmpty) {
          return RefreshIndicator.adaptive(
            backgroundColor: EColors.primary,
            color: EColors.light,
            onRefresh: () => eventController.loadEvents(),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(ESizes.defaultSpace),
                child: 
                Column(
                  children: [
                      TextFormField(
                        readOnly: true,
                        onTap: () => Get.to(() => EEventSearchScreen()),
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                            //borderSide: BorderSide(color: Colors.transparent),
                          ),
                          prefixIcon: Icon(Iconsax.search_normal),
                          suffixIcon: Icon(Iconsax.setting_4, color: EColors.primary),
                          hintText: ETexts.searchHint,
                        ),
                      ),
                      SizedBox(height: ESizes.spaceBtwInputFields),
                              
                      // -- section heading [Featured]
                      ESectionHeading(title: ETexts.featured),
                      SizedBox(height: ESizes.spaceBtwItems),
                              
                      // -- Featured Events List View
                      SizedBox(
                        height: 330,
                        child: EListView(
                          
                          scrollDirection: Axis.horizontal,
                          itemCount: eventController.events.length, 
                          itemBuilder: (context, index) {
                            return EEventInfoContainer(
                              imageUrl: eventController.events[index].imageUrls[0],
                              title: eventController.events[index].title,
                              startDate: eventController.events[index].startDate,
                              endDate: eventController.events[index].endDate,
                              location: eventController.events[index].location,
                              id: eventController.events[index].id,
                            );
                          }
                        ),
                      ),
                      SizedBox(height: ESizes.spaceBtwItems),
                              
                      // -- section heading [Popular Events]
                      ESectionHeading(title: ETexts.popular),
                      SizedBox(height: ESizes.spaceBtwItems),
                              
                      // -- filtering buttons
                      EFilteringButtons(filters: filters, controller: controller),
                      SizedBox(height: ESizes.spaceBtwItems),
                      // -- Popular Events Grid View
                              
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: ESizes.gridViewSpacing,
                          crossAxisSpacing: ESizes.gridViewSpacing,
                          childAspectRatio: 0.80,
                        ),
                        itemCount: eventController.events.length,
                        itemBuilder: (context, index) {
                          
                          return GestureDetector(
                            onTap: () {},
                            child: EEventInfoGridTile(
                              imageUrl: eventController.events[index].imageUrls[0],
                              title: eventController.events[index].title,
                              date: eventController.events[index].startDate,
                              time: eventController.events[index].endDate,
                              location: eventController.events[index].location,
                            ),
                          );
                        },
                      )
                  ],
                ),
              ),
            ),
          );
        } else {
          return Center(
            child: ENotFoundWidget(
              message: ETexts.eventNotFound,
              icon: IconsaxPlusLinear.emoji_sad,
              showActionButton: true,
              onPressed: () {
                final NavigationController controller = Get.put(NavigationController());
                controller.selectedIndex.value = 2;
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(ETexts.createEvent, style: Theme.of(context).textTheme.bodyLarge,),
                  SizedBox(width: ESizes.spaceBtwInputFields),
                  Icon(Iconsax.add_circle, color: dark ? EColors.white : EColors.black, size: 20,)
                ],
              ),
            ),
          );
        }
      }
      
      ),
    );
  }
}
