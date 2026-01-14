import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/mock_data.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../../../core/widgets/info_row.dart';

class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = MockData.bookings;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.bookingHistory),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          final isActive = booking['status'] == AppStrings.active;
          
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        child: Icon(Icons.person),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking['tutorName']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              booking['subject']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusChip(
                        status: booking['status']!,
                        isActive: isActive,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  InfoRow(
                    icon: Icons.calendar_today,
                    text: booking['date']!,
                  ),
                  const SizedBox(height: 8),
                  InfoRow(
                    icon: Icons.access_time,
                    text: booking['time']!,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

