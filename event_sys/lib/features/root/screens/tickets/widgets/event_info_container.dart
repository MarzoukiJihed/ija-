import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EventInfoContainer extends StatelessWidget {
  const EventInfoContainer({
    super.key, 
    this.title, 
    this.startDate, 
    this.endDate, 
    this.location, 
    this.organizer,
  });

  final String? title;
  final String? startDate;
  final String? endDate;
  final String? location;
  final String? organizer;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Container(
      padding: EdgeInsets.all(ESizes.defaultSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title!.isNotEmpty)
            _buildInfoCol(context, "Event", title!),
          if (startDate!.isNotEmpty && endDate!.isNotEmpty)...[
            _buildInfoCol(
              context, "Start Date", 
              EFormatter.beautifiedDateFormat(
                startDate!,
                newFormat: 'EEEE, dd MMM yyyy'
              )
            ),
            _buildInfoCol(
              context, "Delay", 
              "${EFormatter.calculateDateDifference(
                startDate,
                endDate
              )} days",
            ),
          ],
          if (location!.isNotEmpty)
            _buildInfoCol(context, "Location", location!),
          if (organizer!.isNotEmpty)
            _buildInfoCol(context, "Organizer", organizer!, isLast: true),
        ],
      ),
    );
  }
  Widget _buildInfoCol(BuildContext context, String label, String value, {bool isLast = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall,), 
        SizedBox(height: ESizes.spaceBtwItems/2),
        Text(value, style: Theme.of(context).textTheme.bodyLarge),
        !isLast ? SizedBox(height: ESizes.spaceBtwItems) : SizedBox(),
      ],
    );
  }
}