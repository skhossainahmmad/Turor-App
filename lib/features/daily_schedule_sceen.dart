import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:tutor_app/core/const/app_color.dart';
import 'package:tutor_app/core/global_widegts/elevated_btn.dart';

class DailySchedule extends StatefulWidget {
  const DailySchedule({super.key});

  @override
  State<DailySchedule> createState() => _DailyScheduleState();
}

class _DailyScheduleState extends State<DailySchedule> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, List<Event>> _events = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.textPrimaryColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Image.asset(
            'assets/images/favorite.png',
            width: 36,
            height: 36,
          ),
          onPressed: () {
            Navigator.pop(context); // Handle back navigation
          },
        ),
        title: Text(
          'Daily Schedule',
          style: TextStyle(
            fontFamily: 'Chakra Petch',
            color: AppColor.backgroundColor,
            fontSize: 24,
            fontWeight: FontWeight.w600, // Adjust weight as needed
          ),
        ), // Optional - centers the title
        backgroundColor: AppColor.textPrimaryColor, // Custom background color
        elevation: 0, // Remove shadow if needed
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime(2000),
            lastDay: DateTime(2050),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: (day) {
              return _events[day] ?? [];
            },
            calendarStyle: CalendarStyle(
              defaultTextStyle: TextStyle(color: AppColor.backgroundColor),
              todayDecoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
            headerStyle: HeaderStyle(
              // Set chevron icons to white
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: AppColor.primaryColor,
              ), // Previous month button
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: AppColor.primaryColor,
              ), // Next month button
              // Optional: Customize other header elements
              titleTextStyle: TextStyle(
                color: Colors.black,
              ), // Header background
              formatButtonVisible: true,
              titleCentered: true,
              formatButtonShowsNext: false,
              formatButtonDecoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(5),
              ),
              formatButtonTextStyle: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(height: 20),

          Card(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset("assets/images/profile.png"),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Column(
                                children: [
                                  Text("Robert Smith"),
                                  Row(
                                    children: [
                                      Icon(Icons.calendar_month_rounded),
                                      Text("05 july 2023"),
                                    ],
                                  ),
                                ],
                              ),
                              Spacer(flex: 1),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.watch_later_outlined),
                                      Text("11:00 am"),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.arrow_forward_ios_outlined,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                ElevatedBtn(
                  text: "Pending",
                  onPressed: () {},
                  backgroundColor: AppColor.primaryColor,
                  width: 318,
                  height: 44,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),

          Card(
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset("assets/images/profile.png"),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Column(
                                children: [
                                  Text("Robert Smith"),
                                  Row(
                                    children: [
                                      Icon(Icons.calendar_month_rounded),
                                      Text("05 july 2023"),
                                    ],
                                  ),
                                ],
                              ),
                              Spacer(flex: 1),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.watch_later_outlined),
                                      Text("11:00 am"),
                                    ],
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.arrow_forward_ios_outlined,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                ElevatedBtn(
                  text: "Pending",
                  onPressed: () {},
                  backgroundColor: AppColor.primaryColor,
                  width: 318,
                  height: 44,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Event {
  final String title;

  Event(this.title);
}
