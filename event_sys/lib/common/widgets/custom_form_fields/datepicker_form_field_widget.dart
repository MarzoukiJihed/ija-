import 'package:customizable_datetime_picker/date_picker_widget.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/formatters/formatter.dart';

class EDatePickerFormField extends StatelessWidget {
  const EDatePickerFormField({
    super.key, 
    this.date, 
    this.hintText, this.errorText,
    this.firstDate,
    required this.onDateSelected,
  });

  final String? date;
  final String? hintText, errorText;
  final DateTime? firstDate;
  final void Function(String) onDateSelected;


  @override
  Widget build(BuildContext context) {

    final dark = EHelperFunctions.isDarkMode(context);
    
    DateTime? selectedDate;
    return TextFormField(
      readOnly: true,
        onTap: () {
          EHelperFunctions.showBottomSheet(
            Padding(
              padding: const EdgeInsets.only(right: 16.0, left: 16.0, bottom: 16.0),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Select Date",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 20,),
              
                    CustomizableDatePickerWidget(
                      separatorWidget: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32),
                        child: SizedBox(width: 20,)
                      ),
                      firstDate: firstDate ?? DateTime.now(),
                      locale: DateTimePickerLocale.enUs,
                      dateFormat: "dd-MMM-yyyy",                            
                      pickerTheme: DateTimePickerTheme(                
                        itemTextStyle: Theme.of(context).textTheme.bodyLarge!,
                        backgroundColor: Colors.transparent,
                        itemHeight: 80,
                        pickerHeight: 300,
                        dividerTheme: DatePickerDividerTheme(
                          dividerColor: EColors.primary,
                          thickness: 3,
                          height: 2
                        )
                      ),
                      onChange: (date,_) {
                        selectedDate = date;
                      },
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: ESizes.md),
                        ),
                        onPressed: () {
                          if (selectedDate != null) {
                            onDateSelected(EFormatter.formatDate(selectedDate!));
                          } else {
                            onDateSelected(EFormatter.formatDate(DateTime.now()));
                          }
                          Get.back();
                        }, 
                        child: Text("Select", style: Theme.of(context).textTheme.bodyLarge),
                      ),
                    )
                  ],
                ),
            ),
          );
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Iconsax.calendar),
          hintStyle: (date == null || date!.isEmpty)
            ? null
            : dark
              ? TextStyle(color: EColors.light)
              : TextStyle(color: EColors.dark),

          hintText: (date == null || date!.isEmpty) ? hintText : date,
          errorText: errorText,
          border: InputBorder.none,
        ),
      );
  }
}