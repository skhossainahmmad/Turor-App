import 'package:flutter/material.dart';

class TutorCard extends StatelessWidget {
  const TutorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              "assets/images/profile.png",
              width: 70,
              height: 93,
            ),
          ),
          SizedBox(width: 20),

          Expanded(
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Jenny Wilson",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Text(
                      "Subject: Physic\n3 years of experience",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Row(children: [Icon(Icons.star), Text("(73)")]),
                  ],
                ),

                Expanded(
                  flex: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.bookmark),
                      ),

                      ElevatedButton(onPressed: () {}, child: Text("Book Now")),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
