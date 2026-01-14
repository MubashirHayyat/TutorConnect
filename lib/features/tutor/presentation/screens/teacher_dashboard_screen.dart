import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/mock_data.dart';
import '../../../../core/widgets/wallet_balance_card.dart';

class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.teacherDashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wallet Section
            WalletBalanceCard(
              balance: MockData.defaultWalletBalance,
              onWithdraw: () => context.push(AppRoutes.teacherWallet),
            ),
            const SizedBox(height: 24),
            
            // Quick Actions
            const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _ActionCard(icon: Icons.edit, label: AppStrings.editProfile, onTap: () {})),
                const SizedBox(width: 12),
                Expanded(child: _ActionCard(icon: Icons.map, label: AppStrings.travelRadius, onTap: () => context.push(AppRoutes.travelRadius))),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _ActionCard(icon: Icons.schedule, label: AppStrings.availability, onTap: () {})),
                const SizedBox(width: 12),
                Expanded(child: _ActionCard(icon: Icons.history, label: AppStrings.history, onTap: () {})),
              ],
            ),
            
            const SizedBox(height: 24),
            // Recent Requests
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(AppStrings.recentRequests, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text(AppStrings.viewAll)),
              ],
            ),
            _RequestTile(
              studentName: 'Sarah Smith',
              subject: 'IGCSE Math',
              time: 'Today, 2:00 PM',
              onTap: () => context.push('/chat/2'),
            ),
            _RequestTile(
              studentName: 'Mike Johnson',
              subject: 'Physics',
              time: 'Yesterday',
              onTap: () => context.push('/chat/3'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: AppStrings.dashboard),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: AppStrings.messages),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: AppStrings.profile),
        ],
        onTap: (index) {
          if (index == 1) {
            context.push(AppRoutes.teacherMessages);
          } else if (index == 2) {
            context.push(AppRoutes.teacherProfile);
          }
        },
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class _RequestTile extends StatelessWidget {
  final String studentName;
  final String subject;
  final String time;
  final VoidCallback onTap;

  const _RequestTile({required this.studentName, required this.subject, required this.time, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(studentName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subject),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
