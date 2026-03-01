import 'package:event_sys/common/widgets/list_view/custom_list_view.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/formatters/formatter.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class TicketInfoContainer extends StatelessWidget {
  const TicketInfoContainer({
    super.key,
    required this.purchasedTickets, 
    required this.totalPrice, 
    required this.tax,
  });

  final List<Map<String, dynamic>> purchasedTickets;
  final double totalPrice, tax;

  

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    
    return Container(
      padding: EdgeInsets.all(ESizes.defaultSpace),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ESizes.defaultSpace),
        color: dark ? EColors.darkContainer : EColors.lightContainer,
      ),
      child: Column(
        children: [
          
          EListView(
            itemCount: purchasedTickets.length, 
            itemBuilder: (context, index) {
              var ticket = purchasedTickets[index];
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${ticket["quantity"]} Seats(${ticket["seatType"] ?? ticket["ticketType"]})", style: Theme.of(context).textTheme.bodySmall,),
                      Text(EFormatter.formatCurrency(
                        ticket.containsKey("subtotal") ? ticket["subtotal"] : ticket["quantity"] * ticket["price"]
                      ), style: Theme.of(context).textTheme.bodyLarge,),
                    ],
                  ),
                ],
              );
            }
          ),
          SizedBox(height: ESizes.spaceBtwItems),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Tax", style: Theme.of(context).textTheme.bodySmall,),
              Text(EFormatter.formatCurrency(tax), style: Theme.of(context).textTheme.bodyLarge,),
            ],
          ),
          SizedBox(height: ESizes.spaceBtwItems),
          Divider(),
          SizedBox(height: ESizes.spaceBtwItems),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total", style: Theme.of(context).textTheme.bodySmall,),
              Text(EFormatter.formatCurrency(totalPrice + tax), style: Theme.of(context).textTheme.bodyLarge,),
            ],
          ),
        ],
      ),
    );
  }


}
