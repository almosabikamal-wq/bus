import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'base_layout.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Map<String, dynamic>> bookings = [
    {
      "start": "Sana'a",
      "end": "Taiz",
      "company": "Al-Buraq",
      "date": DateTime.now().add(const Duration(days: 2)),
      "period": "Day",
      "seats": 2,
      "ticketId": "TCK-001"
    },
    {
      "start": "Aden",
      "end": "Hadramout",
      "company": "Al-Nimr",
      "date": DateTime.now().add(const Duration(days: 5)),
      "period": "Night",
      "seats": 1,
      "ticketId": "TCK-002"
    },
    {
      "start": "Taiz",
      "end": "Sana'a",
      "company": "Al-Najjar",
      "date": DateTime.now().add(const Duration(days: 1)),
      "period": "Day",
      "seats": 3,
      "ticketId": "TCK-003"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      selectedIndex: _selectedIndex,
      onTabTapped: _onItemTapped,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        child: Column(
          children: bookings.map((booking) {
            final qrData = {
              "start": booking['start'],
              "end": booking['end'],
              "company": booking['company'],
              "date": booking['date'].toIso8601String(),
              "period": booking['period'],
              "seats": booking['seats'],
              "ticketId": booking['ticketId']
            };

            return Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الشركة
                      Row(
                        children: [
                          const Icon(Icons.directions_bus, color: Colors.orange),
                          const SizedBox(width: 8),
                          Text(
                            booking['company'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // نقطة الانطلاق والوجهة
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.green),
                          const SizedBox(width: 8),
                          Text(
                            "${booking['start']} ➜ ${booking['end']}",
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // التاريخ والفترة
                      Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              color: Colors.deepPurpleAccent),
                          const SizedBox(width: 8),
                          Text(
                            DateFormat('yyyy-MM-dd').format(booking['date']),
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54),
                          ),
                          const SizedBox(width: 20),
                          const Icon(Icons.wb_sunny, color: Colors.amber),
                          const SizedBox(width: 8),
                          Text(
                            booking['period'],
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // المقاعد
                      Row(
                        children: [
                          const Icon(Icons.event_seat, color: Colors.blue),
                          const SizedBox(width: 8),
                          Text(
                            "Seats: ${booking['seats']}",
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // رمز QR
                      Center(
                        child: QrImageView(
                          data: qrData.toString(),
                          version: QrVersions.auto,
                          size: 120,
                          foregroundColor: Colors.deepPurpleAccent,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // أزرار الحذف أو تعديل
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () {
                              setState(() {
                                bookings.remove(booking);
                              });
                            },
                            icon: const Icon(Icons.delete, color: Colors.red),
                            label: const Text(
                              "Cancel",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                          const SizedBox(width: 10),
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.edit,
                                color: Colors.deepPurpleAccent),
                            label: const Text(
                              "Edit",
                              style: TextStyle(color: Colors.deepPurpleAccent),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
