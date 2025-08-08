import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tutor_app/core/const/app_color.dart';

class TutorCard extends StatelessWidget {
  final Color? nameTextColor;
  final Color? iconColor;
  const TutorCard({super.key, this.nameTextColor, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Image.asset("assets/images/profile.png", width: 70, height: 93),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Jenny Wilson",
                            style: TextStyle(
                              color: nameTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Text(
                            "Subject: Physic\n3 years of experience",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColor.textSecondaryColor,
                            ),
                          ),
                          Row(
                            children: [
                              RatingBar.builder(
                                itemSize: 20,
                                initialRating: 3,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemPadding: EdgeInsets.symmetric(
                                  horizontal: 0.0,
                                ),
                                itemBuilder: (context, _) =>
                                    Icon(Icons.star, color: Colors.amber),
                                onRatingUpdate: (double value) {},
                              ),

                              Text("(73)"),
                            ],
                          ),
                        ],
                      ),
                      Spacer(flex: 1),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColor.iconBackgroundColor,
                    child: Icon(Icons.bookmark, color: AppColor.primaryColor),
                  ),
                  SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.only(right: 0),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        "Book Now",
                        style: TextStyle(color: AppColor.textPrimaryColor),
                      ),
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
