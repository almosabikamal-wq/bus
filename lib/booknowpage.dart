import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zol_app/gettrip.dart';
import 'paymentpage.dart';

class BookNowPage extends StatefulWidget {
  final String start;
  final String end;
  final String company;
  final DateTime date;
  final String period;
  final int price;

  const BookNowPage({
    super.key,
    required this.start,
    required this.end,
    required this.company,
    required this.date,
    required this.period,
    required this.price,
  });

  @override
  State<BookNowPage> createState() => _BookNowPageState();
}

class _BookNowPageState extends State<BookNowPage> {
  int seatCount = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 2,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Booking Trip",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => GetTripPage()),
            );
          },
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 50),
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.deepPurpleAccent, Colors.purpleAccent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.directions_bus,
                        color: Colors.orange,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.company,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        "${widget.start} ➜ ${widget.end}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('yyyy-MM-dd').format(widget.date),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.wb_sunny, color: Colors.amber),
                      const SizedBox(width: 8),
                      Text(
                        widget.period,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Icon(Icons.attach_money, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        "Price: \$${widget.price}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // عنوان اختيار المقاعد
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select number of seats",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // اختيار المقاعد
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _seatBtn(Icons.remove, () {
                  if (seatCount > 1) setState(() => seatCount--);
                }),
                const SizedBox(width: 30),
                Text(
                  "$seatCount",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 30),
                _seatBtn(Icons.add, () {
                  setState(() => seatCount++);
                }),
              ],
            ),

            const SizedBox(height: 40),

            // زر تأكيد الحجز
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentPage(
                        start: widget.start,
                        end: widget.end,
                        company: widget.company,
                        date: widget.date,
                        period: widget.period,
                        seats: seatCount,
                        price: widget.price,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Confirm Booking",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // زر تعديل عدد المقاعد
  Widget _seatBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 22,
        backgroundColor: Colors.deepPurpleAccent,
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
