import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rechargeapp/view/bonus_history_screen.dart';
import 'package:rechargeapp/view/qr_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rechargeapp/view/user_main_wallet/point_wallet_history_screen.dart';

import '../../api_model/dashboard_data_model.dart';
import '../../view/user_main_wallet/add_fund_screen.dart';

class FundWalletCard extends StatefulWidget {
  final double balance;
  final int points;
  final String cardNumber;
  final VoidCallback? onAddFund;
  final VoidCallback? onWalletHistory;

  const FundWalletCard({
    Key? key,
    required this.balance,
    this.points = 706,
    this.cardNumber = '',
    this.onAddFund,
    this.onWalletHistory,
  }) : super(key: key);

  @override
  State<FundWalletCard> createState() => _FundWalletCardState();
}

class _FundWalletCardState extends State<FundWalletCard> {
  bool _isBalanceVisible = false; // Start with balance hidden like in the image

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFF4081), // Bright pink
            Color(0xFFE91E63), // Deeper pink
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF4081).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Main Wallet',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: widget.onWalletHistory,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.credit_card,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Balance Row
            Row(
              children: [
                Text(
                  _isBalanceVisible
                      ? '₹ ${widget.balance.toStringAsFixed(2)}'
                      : '₹ ***',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isBalanceVisible = !_isBalanceVisible;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      _isBalanceVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.white.withOpacity(0.8),
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

            // Bottom Row with Add Fund and Points
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Add Fund Button
                GestureDetector(
                  onTap: widget.onAddFund,
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Color(0xFFE91E63),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Add Fund',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // Points Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                //     Text(
                // '₹ ${widget.balance.toStringAsFixed(2)}',
                //       style: const TextStyle(
                //         color: Colors.white,
                //         fontSize: 28,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //     Text(
                //       'Points',
                //       style: TextStyle(
                //         color: Colors.white.withOpacity(0.8),
                //         fontSize: 14,
                //         fontWeight: FontWeight.w400,
                //       ),
                //     ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

