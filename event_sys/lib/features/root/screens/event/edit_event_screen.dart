
import 'package:event_sys/common/widgets/custom_form_fields/datepicker_form_field_widget.dart';
import 'package:event_sys/controllers/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/formatters/formatter.dart';

class EditEvent extends StatelessWidget {
  const EditEvent({
    super.key,
   required this.eventId});

  final int eventId ;



  @override
  Widget build(BuildContext context) {

    final EventController controller = Get.find();
    return Obx(() =>Scaffold(
        appBar: EAppBar(
          title: Text('Edit Event'),
          showBackArrow: true,
        ),
        bottomNavigationBar: ESingleButtonBottomNavigationBar(
          onPressed: () => controller.updateEvent(eventId),
          child: Text("Edit Event"),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Edit Title',
                  ),
                  onChanged: (value) => controller.name.value = value,
                ),
                SizedBox(height: ESizes.spaceBtwInputFields,),
                
                EDatePickerFormField(
                  date: controller.startDate.value.isEmpty ? null : controller.startDate.value,
                  hintText: ETexts.startDate,
                  firstDate: DateTime.now().add(const Duration(days: 1)),
                  errorText: controller.startDateError.value.isEmpty ? null : controller.startDateError.value,
                  onDateSelected: (newDate) {
                    final startDate = EFormatter.parseDate(newDate);
                    if (startDate != null && startDate.isBefore(DateTime.now())) {
                      controller.startDateError.value = "Start date cannot be in the past.";
                      controller.startDate.value = "";
                    } else {
                      controller.startDateError.value = '';
                      controller.startDate.value = newDate;
                    }
                  },
                ),
                SizedBox(height: ESizes.spaceBtwInputFields),
                        
                EDatePickerFormField(
                  date: controller.endDate.value.isEmpty ? null : controller.endDate.value,
                  hintText: ETexts.endDate,
                  firstDate: controller.startDate.value.isEmpty ? null : EFormatter.parseDate(controller.startDate.value),
                  errorText: controller.endDateError.value.isEmpty ? null : controller.endDateError.value,
                  onDateSelected: (newDate) {
                    final start = EFormatter.parseDate(controller.startDate.value);
                    final end = EFormatter.parseDate(newDate);
                
                    if (start != null && end!.isBefore(start)) {
                      controller.endDateError.value = "End date cannot be before start date.";
                      controller.endDate.value = "";
                    } else {
                      controller.endDateError.value = '';
                      controller.endDate.value = newDate;
                    }
                  }
                ),
                SizedBox(height: 20,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}