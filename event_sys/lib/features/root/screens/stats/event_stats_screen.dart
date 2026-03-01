
import 'package:event_sys/controllers/stats_controller.dart';
import 'package:event_sys/controllers/ticket_controller.dart';
import 'package:event_sys/models/event.dart';
import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../utils/helpers/helper_functions.dart';
import 'widgets/stats_grid_widget.dart';

class EventStatsScreen extends StatelessWidget {
  const EventStatsScreen({
    super.key,
    required this.event,
  });

  final Event event; 


  @override
  Widget build(BuildContext context) {
    final StatsController statsController = Get.put(StatsController());
    final TicketController ticketController = Get.find();
    statsController.getTotalRevenueByTicketTypes(event.id.toString());
    statsController.getTotalOrders(event.id.toString());
    ticketController.getTicketsByEventId(event.id);
    final dark = EHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: EAppBar(
        title: Text('Event Stats'),
        showBackArrow: true,
      ),
      
      body: Obx(() {
        final entries = statsController.totalRevenueByTicketTypes.values.toList();
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(event.title, 
                      style: Theme .of (context).textTheme.headlineSmall,
                    ),
                    subtitle: Text(
                      EFormatter.beautifiedDateFormat(
                        event.startDate,
                        newFormat: "EEEE, dd MMM yyyy"
                      ), 
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: EColors.primary
                      ),
                    ),
                  ),
                  SizedBox(height: ESizes.spaceBtwItems,),

                  // some stats in a grid layout
                  EEventStatsGridLayoutWidget(
                    event: event, 
                    entries: entries, 
                    totalOrders: statsController.totalOrders.value, 
                    tickets: ticketController.tickets,
                    
                  ),
                  SizedBox(height: ESizes.spaceBtwSections,),

                  // charts section
                  SizedBox(width: double.infinity, child: Text("Charts", style: Theme.of(context).textTheme.headlineLarge, textAlign: TextAlign.center,)),
                  SizedBox(height: ESizes.spaceBtwSections,),
                  Container(
                    padding: const EdgeInsets.all(ESizes.md),
                    height: 200,
                    
                    width: double.infinity,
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
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Total Revenue", style: Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: ESizes.spaceBtwItems),
                              Column(
                                spacing: 10,
                                children: statsController.ticketTypeColors.entries.map((entry) {
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        radius: 6,
                                        backgroundColor: entry.value,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(entry.key, style: Theme.of(context).textTheme.bodySmall),
                                    ],
                                  );
                                }).toList(),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: ESizes.spaceBtwItems,),
                        Expanded(
                          child: PieChart(
                            PieChartData(
                              sections: statsController.totalRevenueByTicketTypes.entries.map((entry) {
                                final type = entry.key;
                                final value = entry.value;
                                final total = statsController.totalRevenueByTicketTypes.values.fold(0.0, (a, b) => a + b);
                                final percent = total == 0 ? 0 : (value / total) * 100;
                                final color = statsController.getColorForTicketType(type);
                                return PieChartSectionData(
                                  value: value,
                                  color: color,
                                  title: '${percent.toStringAsFixed(1)}%',
                                  radius: 80,
                                  titleStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                );
                              }).toList(),
                              sectionsSpace: 2,
                              centerSpaceRadius: 0,
                            ),
                          ),
                        ),
                      ],
                    )

                  ),
                ],
              ),
            ),
          );
        } 
      )  
    );
  }
}

