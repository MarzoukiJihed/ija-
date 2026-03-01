import 'package:flutter/material.dart';

import '../../../../../models/event.dart';
import '../../../../../models/ticket.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/formatters/formatter.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EEventStatsGridLayoutWidget extends StatelessWidget {
  const EEventStatsGridLayoutWidget({
    super.key,
    required this.event,
    required this.entries,
    required this.totalOrders,
    required this.tickets,
  });

  final Event event;
  final List<double> entries;
  final int totalOrders;
  final List<Ticket> tickets;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
                  color: EColors.primary,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(ESizes.defaultSpace),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [  
                          Text("Participants", style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            color: EColors.white
                          )),
                          SizedBox(height: ESizes.sm,),
                          Text(event.participants.length.toString(), style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: EColors.white
                          ),),
                        ],
                      ),
                    ],
                  ),
                )
              ),
            ),
            SizedBox(width: ESizes.spaceBtwItems,),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
                  color: EColors.primary,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(ESizes.defaultSpace),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [  
                          Text('Total incomes', style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            color: EColors.white
                          )),
                          SizedBox(height: ESizes.sm,),
                          Text(EFormatter.formatCurrency(
                            entries.fold(0.0, (sum, value) => sum + value),
                          ),
                          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: EColors.white
                          ),),
                        ],
                      ),
                    ],
                  ),
                )
              ),
            ),
          ],
        ),
        SizedBox(height: ESizes.spaceBtwItems,),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(ESizes.md),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: EColors.black.withAlpha(25),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(5, 10),
                  ),
                ],
                borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
                color: dark ? EColors.darkContainer : EColors.lightContainer ,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [  
                      Text("Total Orders", style: Theme.of(context).textTheme.titleMedium),
                      SizedBox(height: ESizes.sm,),
                      Text('$totalOrders', style: Theme.of(context).textTheme.headlineSmall,),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: ESizes.spaceBtwItems),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: EColors.black.withAlpha(25),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: const Offset(5, 10),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(ESizes.cardRadiusLg),
                  color: dark ? EColors.darkContainer : EColors.lightContainer ,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [  
                        Text("Remaining Seats", style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          color: dark ? EColors.white : EColors.black,
                        )),
                        SizedBox(height: ESizes.sm,),
                        Text('${
                          tickets
                          .map((e) => e.quantity)
                          .fold(0, (a, b) => a + b)
                        }', style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: dark ? EColors.white : EColors.black)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}