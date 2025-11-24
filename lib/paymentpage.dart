import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'UploadReceiptPage.dart';

class PaymentPage extends StatefulWidget {
  final String start;
  final String end;
  final String company;
  final DateTime date;
  final String period;
  final int seats;
  final int price;

  const PaymentPage({
    super.key,
    required this.start,
    required this.end,
    required this.company,
    required this.date,
    required this.period,
    required this.seats,
    required this.price,
  });

  @override
  State<PaymentPage> createState() => _PaymentState();
}

class _PaymentState extends State<PaymentPage> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    int totalPrice = widget.seats * widget.price;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.deepPurpleAccent,
            size: 20,
          ),
        ),
        title: const Text(
          "Payment",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 6,
              shadowColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.company,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.green),
                        const SizedBox(width: 8),
                        Text(
                          "${widget.start} ➜ ${widget.end}",
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: Colors.deepPurpleAccent,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DateFormat('yyyy-MM-dd').format(widget.date),
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Icon(Icons.wb_sunny, color: Colors.amber),
                        const SizedBox(width: 8),
                        Text(
                          widget.period,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.event_seat, color: Colors.blue),
                        const SizedBox(width: 8),
                        Text(
                          "Seats: ${widget.seats}",
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.attach_money,
                          color: Colors.deepPurpleAccent,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Total Price: $totalPrice",
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "Payment Methods",
              style: TextStyle(
                color: Colors.deepPurpleAccent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 180,
              child: PageView.builder(
                itemCount: 4,
                controller: PageController(viewportFraction: 0.85),
                itemBuilder: (context, index) {
                  final cardData = [
                    {
                      "title": "Alamqi Exchange",
                      "number": "25451234",
                      "colors": [Color(0xFF009688), Color(0xFF004D40)],
                      "logo": 'assets/logos/almqy.png',
                    },
                    {
                      "title": "Al-Busairi Exchange",
                      "number": "54568464",
                      "colors": [Color(0xFF1565C0), Color(0xFF0D47A1)],
                      "logo": 'assets/logos/busairi.png',
                    },
                    {
                      "title": "Al-Qutaybi Bank",
                      "number": "557889464",
                      "colors": [Color(0xFF8BC34A), Color(0xFF558B2F)],
                      "logo": 'assets/logos/alqutaybi.png',
                    },
                    {
                      "title": "BinDwal Exchange",
                      "number": "549876554",
                      "colors": [Color(0xFFE53935), Color(0xFFB71C1C)],
                      "logo": 'assets/logos/bindowal.png',
                    },
                  ];
                  final data = cardData[index];
                  bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: EdgeInsets.only(
                        right: 15,
                        top: isSelected ? 0 : 15,
                        bottom: 15,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(
                          colors: data["colors"] as List<Color>,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: isSelected ? 20 : 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                        border: isSelected
                            ? Border.all(
                                color: Colors.deepPurpleAccent,
                                width: 3,
                              )
                            : null,
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.credit_card,
                                color: Colors.white,
                                size: 30,
                              ),
                              Image.asset(
                                data["logo"] as String,
                                height: 40,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            data["title"] as String,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            data["number"] as String,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: MaterialButton(
                color: Colors.deepPurpleAccent,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UploadReceiptPage(
                        start: widget.start,
                        end: widget.end,
                        company: widget.company,
                        date: widget.date,
                        period: widget.period,
                        seats: widget.seats,
                        price: widget.price,
                      ),
                    ),
                  );
                },
                child: Text(
                  "Confirm Payment",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
