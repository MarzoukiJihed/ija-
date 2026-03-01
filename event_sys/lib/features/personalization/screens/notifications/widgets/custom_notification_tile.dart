import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../../../common/styles/notification_description_textstyle.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/formatters/formatter.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class ENotificationTile extends StatelessWidget {
  const ENotificationTile({
    super.key,
    this.content,
    this.topic,
    this.timeStamp
  });

  final String? topic, content;
  final DateTime? timeStamp;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          isThreeLine: true,
          leading: ClipOval(child: Container(
            height: 55,
            width: 55,
            color: EHelperFunctions.getNotificationTopicColor(topic!),
            child: Icon(
              EHelperFunctions.getNotificationIcon(topic!),
              color: EColors.white, size: 35,),)),
          title:  Text(
            topic ?? 'New Notification', 
            style: Theme.of(context).textTheme.titleLarge,
          ),
          subtitle: Row(
            children: [
              SizedBox(
                height: ESizes.spaceBtwSections,
              ),
              Text(
                "${EFormatter.beautifiedDateFormat(timeStamp.toString(), newFormat: 'EEE ,dd MMM')} | ${EFormatter.formatTime(timeStamp)}", 
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          trailing: const Icon(IconsaxPlusLinear.more),
                
        ),
        StyledAsteriskText(
          text: content ?? '',
          normalStyle: Theme.of(context).textTheme.bodyMedium,
          boldStyle: Theme.of(context).textTheme.titleMedium,
        )
      ],
    );
  }
}