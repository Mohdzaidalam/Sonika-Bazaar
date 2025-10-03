import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class BonusHistoryScreen extends StatelessWidget {
  const BonusHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double availableBalance = 599.0;
    final double totalCredited = 599.0;
    final double totalDebited = 0.0;
    final DateTime signupDateTime = DateTime(2025, 5, 29, 15, 23, 17);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bonus History'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        elevation: 0.5,
      ),
      backgroundColor: Colors.grey[200],
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Balance Summary Boxes
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _buildBalanceCard(
                    icon: Icons.account_balance,
                    label: 'Available Balance',
                    amount: '₹${availableBalance.toStringAsFixed(2)}',
                    color: Colors.yellow[700]!,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildBalanceCard(
                    icon: Icons.credit_card,
                    label: 'Total Credited',
                    amount: '₹${totalCredited.toStringAsFixed(2)}',
                    color: Colors.blueGrey[200]!,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildBalanceCard(
                    icon: Icons.money_off,
                    label: 'Total Debited',
                    amount: '₹${totalDebited.toStringAsFixed(2)}',
                    color: Colors.red[100]!,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Bonus History Item
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Icon(Icons.add_circle, color: Colors.green),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₹${totalCredited.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const Text('Sign Up Bonus'),
                      ],
                    ),
                  ),
                  Text(
                    signupDateTime.toString().split('.').first,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard({
    required IconData icon,
    required String label,
    required String amount,
    required Color color,
  }) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
