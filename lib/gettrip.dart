import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zol_app/booknowpage.dart';
import 'package:zol_app/homepage.dart';

class GetTripPage extends StatefulWidget {
  const GetTripPage({super.key});

  @override
  State<GetTripPage> createState() => _GetTripPageState();
}

class _GetTripPageState extends State<GetTripPage> {
  // بيانات بسيطة للرحلات
  final List<Map<String, dynamic>> trips = [
    {
      "start": "Sana'a",
      "end": "Taiz",
      "company": "Al-Buraq",
      "date": DateTime.now().add(Duration(days: 2)),
      "period": "Day",
      "price": 15,
    },
    {
      "start": "Aden",
      "end": "Hadramout",
      "company": "Al-Nimr",
      "date": DateTime.now().add(Duration(days: 5)),
      "period": "Night",
      "price": 20,
    },
    {
      "start": "Taiz",
      "end": "Sana'a",
      "company": "Al-Najjar",
      "date": DateTime.now().add(Duration(days: 1)),
      "period": "Day",
      "price": 18,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // -------------------  AppBar  -------------------
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 2,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Available Trips",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
        ),
      ),

      // -------------------  Body  -------------------
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: trips.map((trip) {
            return Card(
              elevation: 4,
              margin: EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ------- اسم الشركة -------
                    Row(
                      children: [
                        Icon(Icons.directions_bus, color: Colors.orange),
                        SizedBox(width: 8),
                        Text(
                          trip["company"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    // ------- البداية والنهاية -------
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          "${trip['start']} ➜ ${trip['end']}",
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    // ------- التاريخ + الفترة -------
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: Colors.deepPurpleAccent,
                        ),
                        SizedBox(width: 8),
                        Text(
                          DateFormat("yyyy-MM-dd").format(trip["date"]),
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.wb_sunny, color: Colors.amber),
                        SizedBox(width: 8),
                        Text(
                          trip["period"],
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Row(
                      children: [
                        Icon(Icons.attach_money, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          "Price: \$${trip['price']}",
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),

                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BookNowPage(
                                start: trip["start"],
                                end: trip["end"],
                                company: trip["company"],
                                date: trip["date"],
                                period: trip["period"],
                                price: trip["price"],
                              ),
                            ),
                          );
                        },
                        child: Text(
                          "Book Now",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
