
import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_sys/common/widgets/bottom_navigation_bar/single_button_bottom_navbar.dart';
import 'package:event_sys/common/widgets/section_heading/section_header.dart';
import 'package:event_sys/controllers/ticket_controller.dart';
import 'package:event_sys/controllers/user_controller.dart';
import 'package:event_sys/features/personalization/screens/search_user_screen.dart';
import 'package:event_sys/features/root/screens/event/widgets/event_user.dart';
import 'package:event_sys/features/root/screens/payment/ticket_type_and_quantity.dart';
import 'package:event_sys/utils/constants/sizes.dart';
import 'package:event_sys/utils/constants/text_strings.dart';
import 'package:event_sys/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:image_stack/image_stack.dart';
import 'package:readmore/readmore.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../controllers/event_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../chat/event_chat_room_screen.dart';
import 'widgets/about_event_list_tile_widget.dart';

class AboutEventScreen extends StatelessWidget {
  const AboutEventScreen({
    super.key,
    required this.eventId,
  });

  final int eventId;

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);

    final EventController eventController = Get.find();
    final UserController userController = Get.find();
    final CarouselController carouselController = CarouselController();

    eventController.getEventById(eventId);
    Get.find<TicketController>().getTicketsByEventId(eventId);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        isExtended: true,
        backgroundColor: dark ? EColors.darkContainer : EColors.lightContainer,
        onPressed: () {
          //
        },
        child: ShaderMask(
          shaderCallback: (Rect bounds) {
            return EColors.chatbotGradient.createShader(bounds);
          },
          child: SizedBox(
            height: 50,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(IconsaxPlusBold.cpu, color: Colors.white, size: 24),
                const SizedBox(height: 2),
                Text(
                  "Ask Me",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: EAppBar(
        title: Text(ETexts.aboutEvent),
        showBackArrow: true,
        actions: [
          Obx(() {
            final event = eventController.event.value;
            final user = userController.me.value;
            if (event != null && event.participants.any((u) => u.id == user?.id)) {
              return IconButton(
                icon: Icon(IconsaxPlusLinear.messages_2,
                    color: dark ? EColors.white : EColors.black,
                    size: ESizes.iconLg),
                onPressed: () {
                  Get.to(
                    () => EventChatScreen(
                      eventId: event.id,
                      username: "${user?.firstName ?? ''} ${user?.lastName ?? ''}",                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          }),
        ],      ),
      bottomNavigationBar: Obx(() {
        final event = eventController.event.value;
        final organizerId = event?.organizerId;
        final meId = userController.me.value?.id;

        if (organizerId == null) {
          return Container();
        } else if (organizerId != null) {
          userController.getUser(organizerId);
        }

        if (organizerId != null && meId != null && organizerId == meId) {
          return Container(
            color: dark ? EColors.darkContainer : EColors.lightContainer,
            padding: EdgeInsets.all(ESizes.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Iconsax.warning_2, color: EColors.error, size: 18),
                SizedBox(width: ESizes.sm),
                Text(
                  "You are the organizer of this event",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: EColors.error),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ESingleButtonBottomNavigationBar(
          onPressed: () => Get.to(() => TicketTypeAndQuantityScreen(),
              arguments: {"eventId": eventId}),
          child: Text(ETexts.bookNow),
        );
      }),
      body: Obx(() {
        if (eventController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final event = eventController.event.value;
        if (event == null) {
          return Center(child: Text(ETexts.eventNotFound));
        }

        var sortedByPrice = Get.find<TicketController>()
            .tickets
            .map((e) => e.price)
            .toList()
          ..sort();

        final user = userController.user.value;

        return SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(ESizes.defaultSpace / 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Scrollable Section
                    if (event.imageUrls.isNotEmpty)
                      Stack(
                        children: [
                          SizedBox(
                            height: 300,
                            width: double.infinity,
                            child: PageView.builder(
                              controller: carouselController.pageController,
                              itemCount: event.imageUrls.length,
                              onPageChanged: (index) {
                                carouselController.updatePage(index);
                              },
                              itemBuilder: (context, index) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                      ESizes.cardRadiusLg),
                                  child: CachedNetworkImage(
                                    imageUrl: event.imageUrls[index],
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        Center(child: CircularProgressIndicator()),
                                  ),
                                );
                              },
                            ),
                          ),
                          Positioned(
                            left: 16,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: EColors.primary,
                                  shape: CircleBorder(),
                                ),
                                icon: Icon(IconsaxPlusBold.arrow_left,
                                    color: EColors.white),
                                onPressed: () =>
                                    carouselController.previousPage(),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 16,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: EColors.primary,
                                  shape: CircleBorder(),
                                ),
                                icon: Icon(IconsaxPlusBold.arrow_right_1,
                                    color: EColors.white),
                                onPressed: () => carouselController
                                    .nextPage(event.imageUrls.length),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 10,
                            left: 0,
                            right: 0,
                            child: Obx(() => Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                    event.imageUrls.length,
                                    (index) => AnimatedContainer(
                                      duration: Duration(milliseconds: 300),
                                      margin: EdgeInsets.symmetric(horizontal: 4),
                                      width:
                                          carouselController.currentPage.value ==
                                                  index
                                              ? 12
                                              : 8,
                                      height:
                                          carouselController.currentPage.value ==
                                                  index
                                              ? 12
                                              : 8,
                                      decoration: BoxDecoration(
                                        color: carouselController
                                                    .currentPage.value ==
                                                index
                                            ? EColors.primary
                                            : EColors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                )),
                          ),
                        ],
                      ),
                    SizedBox(height: ESizes.spaceBtwItems),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            event.title,
                            maxLines: 2,
                            style: Theme.of(context).textTheme.headlineMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(IconsaxPlusLinear.heart,
                                color:
                                    dark ? EColors.white : EColors.black),
                            SizedBox(width: ESizes.spaceBtwItems / 2),
                            GestureDetector(
                                onTap: () {},
                                child: Icon(IconsaxPlusLinear.hierarchy_2,
                                    color: dark
                                        ? EColors.white
                                        : EColors.black)),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: ESizes.sm),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: ESizes.sm, horizontal: ESizes.sm),
                          decoration: BoxDecoration(
                            color: EColors.primary.withAlpha(50),
                            borderRadius:
                                BorderRadius.circular(ESizes.buttonRadius),
                            border: Border.all(color: Colors.transparent),
                          ),
                          child: Text(event.category,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: EColors.primary, fontSize: 12)),
                        ),
                        SizedBox(width: ESizes.spaceBtwItems),
                        if (event.participants.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              Get.to(() => ESearchUserScreen(
                                    users: event.participants.toList(),
                                  ));
                            },
                            child: Row(
                              children: [
                                SizedBox(
                                  child: ImageStack(
                                    imageList: event.participants
                                        .map((user) => user.profilePicture)
                                        .whereType<String>()
                                        .toList(),
                                    totalCount: event.participants.length,
                                    imageCount: 4,
                                    imageSource: ImageSource.Network,
                                    imageRadius: ESizes.iconLg,
                                    imageBorderWidth: 3,
                                    extraCountTextStyle: TextStyle(
                                      color: dark
                                          ? EColors.white
                                          : EColors.black,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    backgroundColor: dark
                                        ? EColors.darkContainer
                                        : EColors.lightContainer,
                                    imageBorderColor: dark
                                        ? EColors.darkContainer
                                        : EColors.lightContainer,
                                  ),
                                ),
                                SizedBox(width: ESizes.spaceBtwItems),
                                Text(ETexts.going,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(color: EColors.primary)),
                                SizedBox(width: ESizes.spaceBtwItems / 2),
                                Icon(IconsaxPlusLinear.arrow_right,
                                    color: EColors.primary),
                                SizedBox(
                                  width: ESizes.spaceBtwItems,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                    Divider(),
                    SizedBox(height: ESizes.spaceBtwItems),
                    AboutEventListTile(
                      buttonText: ETexts.addToCalendar,
                      dark: dark,
                      icon: Iconsax.calendar_1,
                      showActionButton: true,
                      title: EFormatter.beautifiedDateFormat(event.startDate,
                          newFormat: "EEEE, MMM d yyyy"),
                      subtitle: "The event lasts for 2 days",
                      buttonIcon: Iconsax.calendar_1,
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                    AboutEventListTile(
                      buttonText: "",
                      dark: dark,
                      icon: Iconsax.ticket,
                      title: sortedByPrice.isEmpty
                          ? "Free"
                          : sortedByPrice.length > 1
                              ? "${EFormatter.formatCurrency(sortedByPrice.first)} - ${EFormatter.formatCurrency(sortedByPrice.last)}"
                              : EFormatter.formatCurrency(sortedByPrice.first),
                      subtitle: ETexts.price,
                      buttonIcon: Iconsax.ticket,
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                    Divider(),
                    SizedBox(height: ESizes.spaceBtwItems / 4),
                    user != null
                        ? EUserTile(isOrganizer: true, user: user)
                        : SizedBox(),
                    SizedBox(height: ESizes.spaceBtwSections),
                    ESectionHeading(
                        title: ETexts.description, showActionButton: false),
                    SizedBox(height: ESizes.spaceBtwItems),
                    ReadMoreText(
                      event.description,
                      trimLines: 3,
                      colorClickableText: EColors.primary,
                      trimMode: TrimMode.Line,
                      trimCollapsedText: ETexts.readmore,
                      trimExpandedText: ETexts.readless,
                    ),
                    SizedBox(height: ESizes.spaceBtwItems),
                    ESectionHeading(
                        title: ETexts.gallery, showActionButton: false),
                    SizedBox(height: ESizes.spaceBtwItems),
                    Text(
                      ETexts.availableSoon,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
class CarouselController extends GetxController {
  RxInt currentPage = 0.obs;
  late PageController pageController;

  CarouselController() {
    pageController = PageController();
  }

  void nextPage(int totalImages) {
    if (currentPage.value < totalImages - 1) {
      pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void updatePage(int index) {
    currentPage.value = index;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
