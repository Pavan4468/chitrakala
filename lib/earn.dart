import 'package:flutter/material.dart';

void main() {
  runApp(const EarnApp());
}

class EarnApp extends StatelessWidget {
  const EarnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFF97316),
        fontFamily: 'Roboto',
      ),
      home: const EarnPage(),
    );
  }
}

class EarnPage extends StatelessWidget {
  const EarnPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime(2025, 8, 28, 11, 08);
    final String formattedDateTime = "28 8 2025, 11:08 AM IST";

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Earnings', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.grey[200],
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner with Total Balance and Withdrawal
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Total Balance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '1,540.35',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Withdrawal Request Submitted!'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Withdrawal Request'),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Minimum Withdrawal 2,000/-',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Earning History Section
              const Text(
                'Earning History',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // Changed to black to match the theme
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      // Post Engagement
                      ExpansionTile(
                        title: const Text('Post Engagement', style: TextStyle(color: Colors.black)),
                        subtitle: Text(formattedDateTime, style: TextStyle(color: Colors.black54)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'posts Creat',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  'posts View',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.orange),
                                      SizedBox(width: 5),
                                      Text('120', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.green),
                                      SizedBox(width: 5),
                                      Text('2', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.orange),
                                      SizedBox(width: 5),
                                      Text('60', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.red),
                                      SizedBox(width: 5),
                                      Text('1', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.grey),
                      // Status Engagement
                      ExpansionTile(
                        title: const Text('Status Engagement', style: TextStyle(color: Colors.black)),
                        subtitle: Text(formattedDateTime, style: TextStyle(color: Colors.black54)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  'Status Create',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  'Status View',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.orange),
                                      SizedBox(width: 5),
                                      Text('120', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.yellow),
                                      SizedBox(width: 5),
                                      Text('2', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.orange),
                                      SizedBox(width: 5),
                                      Text('60', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.black),
                                      SizedBox(width: 5),
                                      Text('1', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.grey),
                      // Chat Activity
                      ExpansionTile(
                        title: const Text('Chat Activity', style: TextStyle(color: Colors.black)),
                        subtitle: Text(formattedDateTime, style: TextStyle(color: Colors.black54)),
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.orange),
                                      SizedBox(width: 5),
                                      Text('6', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.favorite, color: Colors.purple),
                                      SizedBox(width: 5),
                                      Text('1', style: TextStyle(color: Colors.black)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.grey),
                      // Referral Activity
                      ExpansionTile(
                        title: const Text('Referral Activity', style: TextStyle(color: Colors.black)),
                        subtitle: const Text('August 2025', style: TextStyle(color: Colors.black54)),
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12.0),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.favorite, color: Colors.purple),
                                          SizedBox(width: 5),
                                          Text('100', style: TextStyle(color: Colors.black)),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.favorite, color: Colors.yellow),
                                          SizedBox(width: 5),
                                          Text('75', style: TextStyle(color: Colors.black)),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.favorite, color: Colors.black),
                                          SizedBox(width: 5),
                                          Text('25', style: TextStyle(color: Colors.black)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                                  child: const Text(
                                    'LLikes',
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.grey),
                      // Total Likes
                      ExpansionTile(
                        title: const Text('Total Likes', style: TextStyle(color: Colors.black)),
                        subtitle: Text(formattedDateTime, style: TextStyle(color: Colors.black54)),
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.favorite, color: Colors.orange),
                                  SizedBox(width: 5),
                                  Text('1000', style: TextStyle(color: Colors.black)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Redesigned Earnings Details Section
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Earnings Details',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Table(
                        border: TableBorder(
                          horizontalInside: BorderSide(color: Colors.grey[300]!),
                          verticalInside: BorderSide(color: Colors.grey[300]!),
                        ),
                        columnWidths: const {
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(1),
                        },
                        children: [
                          const TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Category',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Amount',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Current Month Earnings (Approx)',
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Rs- 369.30', // Placeholder, as no amount was provided
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Last Month Earnings',
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Rs- 369.30',
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Earnings',
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Rs- 270.40', // Placeholder, as no amount was provided
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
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