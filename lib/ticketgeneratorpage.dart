import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'bookings.dart';
import 'dart:convert';

class TicketQrPage extends StatelessWidget {
  final String start;
  final String end;
  final DateTime date;
  final String period;
  final int seats;
  final String ticketId;

  const TicketQrPage({
    super.key,
    required this.start,
    required this.end,
    required this.date,
    required this.period,
    required this.seats,
    required this.ticketId,
  });

  @override
  Widget build(BuildContext context) {
    final ticketData = jsonEncode({
      "start": start,
      "end": end,
      "date": date.toIso8601String(),
      "period": period,
      "seats": seats,
      "ticketId": ticketId,
    });

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("QR Ticket", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.deepPurpleAccent,
            size: 20,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // QR Code
              QrImageView(
                data: ticketData,
                version: QrVersions.auto,
                size: 250,
                foregroundColor: Colors.deepPurpleAccent,
              ),

              SizedBox(height: 20),
              Text(
                "Scan to verify ticket",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),

              SizedBox(height: 10),
              Text(
                "ID: $ticketId",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.deepPurpleAccent,
                ),
              ),

              const SizedBox(height: 30),

              // زر موافق للعودة إلى صفحة الحجوزات
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingsPage()),
                    );
                  },
                  child: const Text(
                    "Agree",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
