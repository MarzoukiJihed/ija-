import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../../common/widgets/custom_form_fields/datepicker_form_field_widget.dart';
import '../../../../../common/widgets/custom_form_fields/dropdown_form_field_widget.dart';
import '../../../../../common/widgets/list_view/custom_list_view.dart';
import '../../../../../common/widgets/section_heading/section_header.dart';
import '../../../../../controllers/event_controller.dart';
import '../../../../../utils/constants/arrays.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/formatters/formatter.dart';
import 'elocation_form_widget.dart';
import 'photo_picker_widget.dart';

class ECreateEventFormWidget extends StatelessWidget {
  const ECreateEventFormWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var eventType = EArrays.eventTypes;
    final EventController eventController = Get.find();
    return Obx(() => SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(ESizes.defaultSpace),
            child: Column(
              children: [
                Column(
                  children: [
                    EPhotosPickerWidget(eventController: eventController),
                    SizedBox(height: ESizes.spaceBtwSections),
                        
                    ESectionHeading(title: ETexts.eventDetails, showActionButton: false,),
                    SizedBox(height: ESizes.spaceBtwItems),
                        
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: ETexts.eventName,
                      ),
                        
                      onChanged: (value) => eventController.name.value = value,
                    ),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                        
                    EDropDownButtonFormField(
                      controller: eventController,
                      showIcon: false,
                      hintText: ETexts.eventType,
                      items: eventType,
                      onChanged: (value) {
                        eventController.type.value = value!;
                      },
                    ),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                        
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: EDatePickerFormField(
                            date: eventController.startDate.value.isEmpty ? null : eventController.startDate.value,
                            hintText: ETexts.startDate,
                            firstDate: DateTime.now().add(const Duration(days: 1)),
                            errorText: eventController.startDateError.value.isEmpty ? null : eventController.startDateError.value,
                            onDateSelected: (newDate) {
                              final startDate = EFormatter.parseDate(newDate);
                              if (startDate != null && startDate.isBefore(DateTime.now())) {
                                eventController.startDateError.value = "Start date cannot be in the past.";
                                eventController.startDate.value = "";
                              } else {
                                eventController.startDateError.value = '';
                                eventController.startDate.value = newDate;
                              }
                            },
                          ),
                        ),
                        SizedBox(width: ESizes.spaceBtwInputFields),
                                
                        Expanded(
                          child: EDatePickerFormField(
                            date: eventController.endDate.value.isEmpty ? null : eventController.endDate.value,
                            hintText: ETexts.endDate,
                            firstDate: eventController.startDate.value.isEmpty ? null : EFormatter.parseDate(eventController.startDate.value),
                            errorText: eventController.endDateError.value.isEmpty ? null : eventController.endDateError.value,
                            onDateSelected: (newDate) {
                              final start = EFormatter.parseDate(eventController.startDate.value);
                              final end = EFormatter.parseDate(newDate);
                
                              if (start != null && end!.isBefore(start)) {
                                eventController.endDateError.value = "End date cannot be before start date.";
                                eventController.endDate.value = "";
                              } else {
                                eventController.endDateError.value = '';
                                eventController.endDate.value = newDate;
                              }
                            }
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: ESizes.spaceBtwInputFields),
                        
                    ELocationFormField(eventController: eventController),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                        
                    Row(
                      children: [
                        Text(
                          "Add Ticket Information", 
                          style: Theme.of(context).textTheme.titleMedium
                        ),
                        SizedBox(width: ESizes.spaceBtwItems),
                        IconButton(
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.all(ESizes.sm),
                          ),
                          onPressed: () {
                            //Get.to(() => TicketTypeAndQuantityScreen());
                            showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                actions: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () => Get.back(),
                                          child: Text(ETexts.cancel),
                                        ),
                                      ),
                                      SizedBox(width: ESizes.spaceBtwItems),
                        
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.green,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: ESizes.sm,
                                              vertical: ESizes.md,
                                            )
                                          ),
                                          onPressed: () {
                                            if (eventController.ticketType.isNotEmpty
                                              ) {
                                              eventController.tickets.add(
                                                {
                                                  "seatType": eventController.ticketType.value,
                                                  "quantity": eventController.ticketQuantity.value,
                                                  "price": eventController.ticketPrice.value,
                                                }
                                              );
                                            }
                                            Get.back();
                                          },
                                          child: Text(ETexts.eSave),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                                title: Text("Ticket information"),
                                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextFormField(
                                      decoration: InputDecoration(
                                        hintText: "Type",
                                      ),
                                      onChanged: (value) => eventController.ticketType.value = value,
                                    ),
                                    SizedBox(height: ESizes.spaceBtwInputFields),
                                    TextFormField(
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        hintText: "Quantity",
                                      ),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                                      ],
                                      onChanged: (value) => eventController.ticketQuantity.value = value == "" ? 0 : int.parse(value),
                                    ),
                                    SizedBox(height: ESizes.spaceBtwInputFields),
                                    TextFormField(
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        hintText: "Price",
                                        suffixText: "DT"
                                      ),
                                      onChanged: (value) {
                                        eventController.ticketPrice.value = (value == "" ? 0.0 : double.parse(value));
                                      },                              ),
                                  ],
                                ),
                              );
                            });
                          },
                         icon: Icon(IconsaxPlusBold.add, color: Colors.lightGreen, size: 30,),
                        )
                      ],
                    ),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                    
                    Container(
                      alignment: Alignment.topLeft,
                      width: double.infinity,
                      height: eventController.tickets.isEmpty ? null : 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ESizes.borderRadiusLg),
                      ),
                      child: eventController.tickets.isEmpty ? Text("No tickets...", style: Theme.of(context).textTheme.bodySmall,) : EListView(
                
                        itemCount: eventController.tickets.length,
                        itemBuilder: (context, index) {
                          return 
                          
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(ESizes.borderRadiusMd),
                              border: Border.all(
                                color: EColors.primary,
                                width: 1,
                              ),
                            ),
                            child: ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    "${eventController.tickets[index]["seatType"]}", 
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  SizedBox(width: ESizes.sm),
                                  Text(
                                    "${eventController.tickets[index]["price"]} DT",
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              subtitle: Text("${eventController.tickets[index]["quantity"]} available seats", style: Theme.of(context).textTheme.bodySmall,),
                              trailing: IconButton(
                                onPressed: () {
                                  eventController.tickets.removeAt(index);
                                },
                                icon: Icon(Iconsax.trash, color: Colors.red,),
                              )
                            )
                            
                          );
                        },
                      ),
                    ),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                    
                    TextFormField(
                      maxLines: 5,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        hintText: ETexts.eventDescription,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) => eventController.description.value = value,
                    ),
                    SizedBox(height: ESizes.spaceBtwInputFields),
                  ],
                ),
              ],
            ),
          ),
        ),
    );
  }
}
