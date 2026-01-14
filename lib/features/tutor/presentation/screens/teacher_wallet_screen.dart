import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/mock_data.dart';
import '../../../../core/widgets/wallet_balance_card.dart';

class TeacherWalletScreen extends StatelessWidget {
  const TeacherWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = MockData.transactions;
    final totalBalance = MockData.defaultWalletBalance;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.wallet),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            WalletBalanceCard(
              balance: totalBalance,
              onWithdraw: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Withdrawal feature coming soon'),
                  ),
                );
              },
            ),

            // Transaction History
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    AppStrings.transactionHistory,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(AppStrings.viewAll),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Transaction List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                final isPositive = transaction['isPositive'] as bool;
                final amount = transaction['amount'] as double;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isPositive
                            ? const Color(0xFF00A896).withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isPositive ? Icons.arrow_downward : Icons.arrow_upward,
                        color: isPositive
                            ? const Color(0xFF00A896)
                            : Colors.red,
                      ),
                    ),
                    title: Text(
                      transaction['description'] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          transaction['type'] as String,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          transaction['date'] as String,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: Text(
                      '${isPositive ? '+' : '-'}\$${amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isPositive
                            ? const Color(0xFF00A896)
                            : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

