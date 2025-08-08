import 'package:flutter/material.dart';
import 'package:tutor_app/core/const/app_color.dart';
import 'package:tutor_app/core/global_widegts/tutor_card.dart';

class LightFavoriteTutors extends StatefulWidget {
  const LightFavoriteTutors({super.key});

  @override
  State<LightFavoriteTutors> createState() => _LightFavoriteTutorsState();
}

class _LightFavoriteTutorsState extends State<LightFavoriteTutors> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 32),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/favorite.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SizedBox(width: MediaQuery.of(context).size.width * 0.1),

                  Text(
                    "Favorite Turoris",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 15,
                itemBuilder: (context, index) => TutorCard(
                  nameTextColor: AppColor.backgroundColor,
                  iconColor: AppColor.ratingStarColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
