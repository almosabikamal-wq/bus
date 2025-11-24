import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:zol_app/gettrip.dart';
import 'base_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  String? selectedStart;
  String? selectedEnd;
  String? selectedCompany;
  String? selectedPeriod;
  DateTime? selectedDate;
  int seatCount = 1;

  final List<String> startPoints = ["Sana'a", "Aden", "Taiz", "Hadramout"];
  final List<String> endPoints = ["Sana'a", "Aden", "Taiz", "Hadramout"];
  final List<String> companies = ["Al-Buraq", "Al-Najjar", "Al-Nimr"];
  final List<String> periods = ["Day", "Night"];

  void _onTab(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      selectedIndex: _selectedIndex,
      onTabTapped: _onTab,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello, Jane Doe!",
              style: TextStyle(
                color: Colors.deepPurpleAccent,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            // صورة
            Container(
              height: 120,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset("assets/com.jpg", fit: BoxFit.cover),
            ),

            SizedBox(height: 20),

            // صندوق الفلتر
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Filter Trips",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurpleAccent,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 6),
                  Container(
                    height: 3,
                    width: 60,
                    color: Colors.deepPurpleAccent,
                  ),

                  SizedBox(height: 20),

                  // Start Point
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      hint: Text("Select Start Point"),
                      value: selectedStart,
                      isExpanded: true,
                      underline: SizedBox(),
                      onChanged: (val) => setState(() => selectedStart = val),
                      items: startPoints
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                    ),
                  ),

                  SizedBox(height: 15),

                  // End Point
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButton<String>(
                      hint: Text("Select End Point"),
                      value: selectedEnd,
                      isExpanded: true,
                      underline: SizedBox(),
                      onChanged: (val) => setState(() => selectedEnd = val),
                      items: endPoints
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                    ),
                  ),

                  SizedBox(height: 15),

                  // Company + Seats
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButton<String>(
                            hint: Text("Select Company"),
                            value: selectedCompany,
                            isExpanded: true,
                            underline: SizedBox(),
                            onChanged: (val) =>
                                setState(() => selectedCompany = val),
                            items: companies
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),

                      SizedBox(width: 15),

                      // Seats
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (seatCount > 1) {
                                setState(() => seatCount--);
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.deepPurpleAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "$seatCount",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => setState(() => seatCount++),
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.deepPurpleAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  // Date + Period
                  Row(
                    children: [
                      // Date
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            DateTime? pick = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(Duration(days: 365)),
                            );
                            if (pick != null)
                              setState(() => selectedDate = pick);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 12,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  color: Colors.deepPurpleAccent,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  selectedDate == null
                                      ? "Select Date"
                                      : DateFormat(
                                          'yyyy-MM-dd',
                                        ).format(selectedDate!),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      // Period
                      
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),



                          child: DropdownButton<String>(
                            hint: Text("Period"),
                            value: selectedPeriod,
                            underline: SizedBox(),
                            isExpanded: true,
                            onChanged: (val) =>
                                setState(() => selectedPeriod = val),
                            items: periods
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // Button
                  SizedBox(
                    width: double.infinity,
                    child: MaterialButton(
                      color: Colors.deepPurpleAccent,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => GetTripPage()),
                        );
                      },
                      child: Text(
                        "Get Trip",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
