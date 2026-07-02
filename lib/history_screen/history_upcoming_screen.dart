import 'package:flutter/material.dart';
import 'package:med_care/utils/app_colors.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {

  void showReviewSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Center(
                  child: Text(
                    "Review",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 20),

                const Text("Ratings"),

                const SizedBox(height: 10),

                Row(
                  children: List.generate(
                    5,
                        (index) => const Icon(Icons.star_border, color: Colors.orange),
                  ),
                ),

                const SizedBox(height: 20),

                const Text("Your review"),

                const SizedBox(height: 10),

                TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Write your review",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        child: const Text("Submit",style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showNotificationSheet(BuildContext context) {
    bool isOn = true;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Center(
                    child: Container(
                      height: 5,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Notification",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green.shade200),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Activate notifications"),
                        Switch(
                          value: isOn,
                          onChanged: (value) {
                            setState(() {
                              isOn = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      child: const Text("Submit",style: TextStyle(color: Colors.white),),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void showRescheduleSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Center(
                  child: Text(
                    "Reschedule Appointment",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 20),

                const Text("Working Hours"),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    timeChip("9.00 AM"),
                    timeChip("10.00 AM"),
                    timeChip("1.00 PM"),
                    timeChip("2.00 PM"),
                    timeChip("3.00 PM"),
                    timeChip("4.00 PM"),
                  ],
                ),

                const SizedBox(height: 20),

                const Text("Schedule"),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 10,
                  children: [
                    dateChip("Wed\n22"),
                    dateChip("Thu\n23"),
                    dateChip("Fri\n24"),
                    dateChip("Sat\n25"),
                    dateChip("Sun\n26"),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        child: const Text("Reschedule",style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'History',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: const Icon(Icons.arrow_back),
        ),

        body: DefaultTabController(length: 2,
            child: Column(
              children: [

                Container(
                  margin: EdgeInsets.all(1),
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.shade200
                  ),
                  child: TabBar(
                    indicator: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20)

                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor: AppColors.primary,
                    tabs: [
                      Tab(text: 'Upcoming',),

                      Tab(text: 'Completed',),
                    ],
                  ),

                ),
                Expanded(
                    child: TabBarView
                      (children: [

                      Column(
                        children: [
                          DocCard1(
                            context,
                                () => showRescheduleSheet(context),
                          ),
                          DocCard2(
                            context,
                                () => showRescheduleSheet(context),
                          ),
                        ],
                      ),


                      Column(
                        children: [
                          DocCard3(
                            context,
                                () => showReviewSheet(context),
                          ),
                          DocCard4(
                            context,
                                () => showNotificationSheet(context),
                          ),
                        ],
                      )

                    ]
                    )
                )


              ],
            )

        )
    );
  }

}

Widget DocCard1(BuildContext context, VoidCallback onReschedule) {
  return Container(
      height: 287,
      width: double.infinity,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          Text('Dr. Sufiyan shaikh',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

          Row(
            children: [
              Text('General sergen'),

              SizedBox(width: 150,),

              Image.asset('assets/doc2.png',
                fit: BoxFit.cover,
                height: 60,
                width: 60,
              )
            ],
          ),

          Text('...................................................................................'),
          Row(

            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Date & Time'),

                  Text('Wednesday, 29 feb\n 4.00PM',style: TextStyle(color: AppColors.primary),)
                ],
              ),

              SizedBox(
                width: 45,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location'),

                  Text('Bella sergary clinic\nvia grib 10',style: TextStyle(color: AppColors.primary),)

                ],
              )
            ],
          ),

          SizedBox(height: 10,),

          Container(
              height: 70,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200
              ),
              child: Row(
                children: [
                  Icon(Icons.notification_add_sharp),

                  SizedBox(width: 15,),
                  Text('Notification'),
                  TextButton(onPressed: (){},
                      child: Text('On,',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary),)),

                  SizedBox(
                      height: 40,
                      width: 145,
                      child: ElevatedButton(
                        onPressed: onReschedule,
                        child: Text('Reschedule', style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                      )
                  ),
                ],
              )
          )
        ],
      )
  );
}

Widget DocCard2(BuildContext context, VoidCallback onReschedule){
  return Container(
      height: 260,
      width: double.infinity,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Text('Dr. Lucca rossi',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

            Row(
              children: [
                Text('Spicialist sergen'),

                SizedBox(width: 150,),

                Image.asset('assets/doc1.png',
                  fit: BoxFit.cover,
                  height: 60,
                  width: 60,
                )
              ],
            ),

            Text('.................................................................................'),
            Row(

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date & Time'),

                    Text('Wednesday, 22 feb\n 1.00PM',style: TextStyle(color: AppColors.primary),)
                  ],
                ),

                SizedBox(
                  width: 45,
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Location'),

                    Text('Browtan the next\nvia grib 10',style: TextStyle(color: AppColors.primary),)

                  ],
                )
              ],
            ),

            SizedBox(height: 10,),

            Container(
                height: 40,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.grey.shade200
                ),
                child: Row(

                  children: [
                    Icon(Icons.notification_add_sharp),

                    SizedBox(width: 15,),
                    Text('Notification'),
                    TextButton(onPressed: (){},
                        child: Text('On,',style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primary),)),

                    SizedBox(
                        height: 40,
                        width: 145,
                        child: ElevatedButton(
                          onPressed: onReschedule,
                          child: Text('Reschedule', style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                        )
                    ),
                  ],
                )
            )
          ]
      )
  );
}

Widget DocCard3(BuildContext context, VoidCallback onReview) {
  return Container(
      height: 295,
      width: double.infinity,
      margin: EdgeInsets.all(4),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          Text('Dr. Sufiyan shaikh',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

          Row(
            children: [
              Text('General sergen'),

              SizedBox(width: 150,),

              Image.asset('assets/doc2.png',
                fit: BoxFit.cover,
                height: 60,
                width: 60,
              )
            ],
          ),

          Text('...................................................................................'),
          Row(

            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Date & Time'),

                  Text('Wednesday, 29 feb\n 4.00PM',style: TextStyle(color: AppColors.primary),)
                ],
              ),

              SizedBox(
                width: 45,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location'),

                  Text('Bella sergary clinic\nvia grib 10',style: TextStyle(color: AppColors.primary),)

                ],
              )
            ],
          ),

          SizedBox(height: 10,),

          Container(
              height: 70,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.grey.shade200
              ),
              child:Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  SizedBox(
                    height: 40,
                    width: 160,
                    child: ElevatedButton(
                      onPressed: onReview,
                      child: Text(
                        'Add review',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 40,
                    width: 170,
                    child: ElevatedButton(
                      onPressed: onReview,
                      child: Text(
                        'Next Appointment',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ),
                ],
              )
          )



        ],
      )
  );
}
Widget DocCard4(BuildContext context, VoidCallback onNotification) {
  return Container(
      height: 260,
      width: double.infinity,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Text('Dr. Lucca rossi',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

            Row(
              children: [
                Text('Spicialist sergen'),

                SizedBox(width: 150,),

                Image.asset('assets/doc1.png',
                  fit: BoxFit.cover,
                  height: 60,
                  width: 60,
                )
              ],
            ),

            Text('...................................................................................'),
            Row(

              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date & Time'),

                    Text('Wednesday, 22 feb\n 1.00PM',style: TextStyle(color: AppColors.primary),)
                  ],
                ),

                SizedBox(
                  width: 40,
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Location'),

                    Text('Browtan the next\nvia grib 10',style: TextStyle(color: AppColors.primary),)

                  ],
                )
              ],
            ),

            SizedBox(height: 10,),

            Container(
                height: 40,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.grey.shade200
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Column(
                      children: [

                      

                        TextButton(
                          onPressed: onNotification,
                          child: Text(
                            'On',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        )
                      ],
                    ),

                    SizedBox(
                      height: 60,
                      width: 150,
                      child: ElevatedButton(onPressed: (){},
                        child: Text('Next Appointment',style: TextStyle(color: AppColors.primary),),style: ElevatedButton.styleFrom(

                        ),
                      ),
                    ),
                  ],
                )
            )
          ]
      )
  );
}

Widget timeChip(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(text),
  );
}

Widget dateChip(String text) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(text, textAlign: TextAlign.center),
  );
}
