
import 'package:event_sys/common/widgets/section_heading/section_header.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:event_sys/features/root/screens/event/about_event.dart';
import 'package:event_sys/features/root/screens/event/widgets/elocation_form_widget.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/list_view/custom_list_view.dart';
import '../../../../utils/formatters/formatter.dart';
import '../../controllers/search_controller.dart';

class EEventSearchScreen extends StatelessWidget {
  const EEventSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EventController eventController = Get.find();
    final ESearchController searchController = Get.find();

    return Obx(
      () { 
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
                    eventController.filterEvents(title: value);
                  },
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(0),
                    hintText: 'Search',
                    prefixIcon:  searchController.searchInput.value.isNotEmpty ? GestureDetector(
                      onTap: () => searchController.clearSearch(),
                      child: Icon(IconsaxPlusBold.close_circle)
                    ):Icon(Icons.search),
                    suffixIcon:GestureDetector(
                      onTap: () async {
                        searchController.isSelect.value = !searchController.isSelect.value;
                        if (searchController.isSelect.value) {
                          await EHelperFunctions.showBottomSheet(
                            Obx(
                              () => Scaffold(
                                bottomNavigationBar: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: ESizes.defaultSpace,
                                    vertical: ESizes.sm,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () { 
                                            eventController.resetFilters();
                                          },
                                          child: const Text('Reset'),
                                        ),
                                      ),
                                      SizedBox(width: ESizes.spaceBtwItems,),
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () async {
                                            eventController.filterEvents();
                                            searchController.isSelect.value = false;
                                            Get.back();
                                          },
                                          child: const Text('Apply'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                body:
                                 Padding(
                                   padding: const EdgeInsets.all(ESizes.defaultSpace),
                                   child: SingleChildScrollView(
                                     child: Column(
                                     crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        ESectionHeading(title: 'Categories',showActionButton: false,),
                                        SizedBox(height: ESizes.spaceBtwItems,),
                                        
                                        Wrap(
                                          crossAxisAlignment: WrapCrossAlignment.start,
                                          alignment: WrapAlignment.start,
                                          runAlignment: WrapAlignment.start,
                                          children: [
                                            for (var item in eventController.categories) ...[
                                              ChoiceChip(
                                                showCheckmark: false,
                                                selected: eventController.selectedCategories.contains(item),
                                                label: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      EHelperFunctions.getCategoryIcon(item), 
                                                      color: eventController.selectedCategories.contains(item) 
                                                        ? EColors.white
                                                        : EColors.buttonPrimary, 
                                                      size: 16,
                                                    ),
                                                    SizedBox(width: ESizes.sm,),
                                                    Text(item),
                                                  ],
                                                ),
                                                onSelected: (selected) {
                                                  if (selected) {
                                                    eventController.selectedCategories.add(item);
                                                  } else {
                                                    eventController.selectedCategories.remove(item);
                                                  }
                                                },
                                              ),
                                              if (item != eventController.categories.last) ...[
                                                SizedBox(width: ESizes.sm,)
                                              ]
                                            ]
                                              
                                          ]
                                        ),
                                        SizedBox(height: ESizes.spaceBtwSections,),

                                        ESectionHeading(title: 'Location',showActionButton: false,),
                                        SizedBox(height: ESizes.spaceBtwItems,),
                                        
                                        ELocationFormField(eventController: eventController),
                                        
                                      ],
                                      ),
                                   ),
                                 )
                              ),
                            )
                          ); // Reset when sheet closes
                        }
                      },
                      child:searchController.isSelect.value ? Icon(IconsaxPlusBold.setting_4) : Icon(IconsaxPlusLinear.setting_4)),
                    focusedBorder: const OutlineInputBorder().copyWith(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              )
            ),
            body: Padding(
              padding: const EdgeInsets.all(8.0),
              child: eventController.isLoading.value ? Center(
                child: CircularProgressIndicator(
                  color: EColors.primary,
                  strokeWidth: 2,
                ),
              ) : eventController.filteredEvents.isEmpty ? Center(
                child: Text("No events found"),
              ) : SingleChildScrollView(
               child: Padding(
                 padding: const EdgeInsets.all(ESizes.defaultSpace),
                 child: EListView(
                    itemCount: eventController.filteredEvents.length, 
                    itemBuilder: (context, index) {
                      final event = eventController.filteredEvents[index];
                      return Card(
                        color: EColors.light,
                        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: event.imageUrls[0] != null && event.imageUrls[0].isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  event.imageUrls[0],
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Icon(Icons.event, size: 48, color: EColors.primary),
                          title: Text(
                            event.title,
                            style: Theme.of(context).textTheme.titleMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 6),
                              if (event.location != null)
                                Row(
                                  children: [
                                    Icon(Iconsax.location, size: 16, color: EColors.primary),
                                    SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        event.location,
                                        style: Theme.of(context).textTheme.bodySmall,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              SizedBox(height: 4),
                              if (event.startDate != null)
                                Row(
                                  children: [
                                    Icon(Iconsax.calendar, size: 16, color: EColors.primary),
                                    SizedBox(width: 6),
                                    Text(
                                      EFormatter.beautifiedDateFormat(
                                        event.startDate,
                                        newFormat: "dd MMMM yyyy",
                                      ),
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 18, color: EColors.primary),
                          onTap: () {
                            // Navigate to event details
                            Get.to(() => AboutEventScreen(eventId: event.id));
                          },
                        ),
                      );
                    },
                  ),
               )
              ),
            ),
          )
        );
      }
    );
  }
}