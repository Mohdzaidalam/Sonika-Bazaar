import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rechargeapp/view/user_main_wallet/comission_wallet_transfer_screen.dart';
import 'package:rechargeapp/view/user_main_wallet/upgrade_screen.dart';

import '../../widgets/business_screen_widget/business_id_card_widget.dart';
import '../user_main_wallet/Topup_wallet_pg_screen.dart';
import '../user_main_wallet/comission_wallet_history.dart';
import '../user_main_wallet/direct_active_screen.dart';
import '../user_main_wallet/direct_deactive_screen.dart';
import '../user_main_wallet/direct_downline_screen.dart';
import '../user_main_wallet/fund_request_screen.dart';
import '../user_main_wallet/kyc_screen.dart';
import '../user_main_wallet/pin_list_screen.dart';
import '../user_main_wallet/pin_request_screen.dart';
import '../user_main_wallet/pin_transfer_Screen.dart';
import '../user_main_wallet/point_wallet_history_screen.dart';
import '../user_main_wallet/rank_wise_team_screen.dart';
import '../user_main_wallet/total_active_Screen.dart';
import '../user_main_wallet/total_deactive_Screen.dart';
import '../user_main_wallet/total_downline_screen.dart';
import '../user_main_wallet/wallet_history_screen.dart';
import '../user_main_wallet/wallet_transfer_screen.dart';
class BusinessScreen extends StatefulWidget {
  const BusinessScreen({super.key});

  @override
  State<BusinessScreen> createState() => _BusinessScreenState();
}

class _BusinessScreenState extends State<BusinessScreen> {
  String _selectedOption = 'Pin Transfer';

  final List<String> _dropdownItems = [
    'Pin Transfer',
    'Pin Request',
    'Pin List',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const BusinessIdCardWidget(),
              const SizedBox(height: 12),
              //  Bottom Grid (4 Buttons)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 16, top: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2.3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  children: [
                    _fixedHeightMenu(
                      PopupMenuButton<String>(
                        icon: _buildGridTile(Icons.swap_horiz, "Main Wallet"),
                        onSelected: (value) {
                          switch (value) {
                            case 'Topup Wallet':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TopupWalletPgScreen()));
                              break;
                            case 'Wallet Transfer':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const WalletTransferScreen()));
                              break;
                            case 'Fund Request':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const FundRequestScreen()));
                              break;
                            case 'Wallet History':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const WalletHistoryScreen()));
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(value: 'Topup Wallet', child: Text('Topup Wallet')),
                          const PopupMenuItem<String>(value: 'Wallet Transfer', child: Text('Wallet Transfer')),
                          const PopupMenuItem<String>(value: 'Fund Request', child: Text('Fund Request')),
                          const PopupMenuItem<String>(value: 'Wallet History', child: Text('Wallet History')),
                        ],
                      ),
                    ),

                    _fixedHeightMenu(
                      PopupMenuButton<String>(
                        icon: _buildGridTile(Icons.sync, "Commission Wallet",),
                        onSelected: (value) {
                          switch (value) {
                            case 'Commission Wallet Transfer':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ComissionWalletTransferScreen()));
                              break;
                            case 'Commission Wallet History':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ComissionWalletHistory()));
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(value: 'Commission Wallet Transfer', child: Text('Commission Wallet Transfer')),
                          const PopupMenuItem<String>(value: 'Commission Wallet History', child: Text('Commission Wallet History')),
                        ],
                      ),
                    ),

                    _fixedHeightMenu(
                      PopupMenuButton<String>(
                        icon: _buildGridTile(Icons.storefront, "Point Wallet"),
                        onSelected: (value) {
                          switch (value) {
                            case 'Point Wallet History':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const PointWalletHistoryScreen()));
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(value: 'Point Wallet History', child: Text('Point Wallet History')),
                        ],
                      ),
                    ),

                    _fixedHeightMenu(
                      PopupMenuButton<String>(
                        icon: _buildGridTile(Icons.groups, "Genealogy"),
                        onSelected: (value) {
                          switch (value) {
                            case 'direct_downline':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const DirectDownlineScreen(),),);
                              break;
                            case 'direct_active':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const DirectActiveScreen()));
                              break;
                            case 'direct_deactive':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const DirectDeactiveScreen()));
                              break;
                            case 'total_downline':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TotalDownlineScreen()));
                              break;
                            case 'total_active':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TotalActiveScreen()));
                              break;
                            case 'total_deactive':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TotalDeactiveScreen()));
                              break;
                            case 'rank_wise_team':
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const RankWiseTeamScreen()));
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(enabled: false, child: Text("GENEALOGY:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
                          const PopupMenuDivider(),
                          const PopupMenuItem<String>(value: 'direct_downline', child: Text('Direct Downline')),
                          const PopupMenuItem<String>(value: 'direct_active', child: Text('Direct Active')),
                          const PopupMenuItem<String>(value: 'direct_deactive', child: Text('Direct Deactive')),
                          const PopupMenuItem<String>(value: 'total_downline', child: Text('Total Downline')),
                          const PopupMenuItem<String>(value: 'total_active', child: Text('Total Active')),
                          const PopupMenuItem<String>(value: 'total_deactive', child: Text('Total Deactive')),
                          const PopupMenuItem<String>(value: 'rank_wise_team', child: Text('Rank Wise Team')),
                        ],
                        color: Colors.white,
                      ),
                    ),

                    _buildGridTile(Icons.repeat_on, "Report"),
                    InkWell(
                      onTap: () => Get.to(() => const KycScreen()),
                      child: _buildGridTile(Icons.document_scanner, "KYC"),
                    ),
                    _buildGridTile(Icons.lock_reset_outlined, "Change Password"),
                    _buildGridTile(Icons.lock_reset_outlined, "Change Transition Password"),
                    _buildGridTile(Icons.manage_accounts, "Add Nominee"),
                    InkWell(
                        onTap: (){
                          Get.to(UpgradeScreen());
                        },
                        child: _buildGridTile(Icons.upgrade, "Upgrade",)),
                  ],
                ),
              ),

              // Dropdown Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.account_balance_wallet, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButton<String>(
                          value: _selectedOption,
                          isExpanded: true,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down),
                          items: _dropdownItems
                              .map((item) =>
                              DropdownMenuItem(value: item, child: Text(item)))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedOption = value);
                              _navigateToScreen(value);
                            }
                          },
                        ),
                      ),
                      const Text("0",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),

              // Change Account Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.orange.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.orange.shade100,
                        child: const Icon(Icons.account_circle, color: Colors.orange, size: 28),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Change Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.orange)),
                            SizedBox(height: 4),
                            Text('Switch between user accounts easily', style: TextStyle(fontSize: 13, color: Colors.black54)),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.orange),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          // TODO: Implement change account logic
                        },
                        child: const Text('Change', style: TextStyle(color: Colors.orange)),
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

  Widget _buildGridTile(IconData icon, String title, {String? trailing}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 30),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 12),
              maxLines: 2,
            ),
          ),
          if (trailing != null) Text(trailing, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _fixedHeightMenu(Widget child) {
    return SizedBox(height: 60, child: child);
  }
  void _navigateToScreen(String option) {
    Widget screen;

    switch (option) {
      case "Pin List":
        screen = const PinListScreen();
        break;
      case "Pin Request":
        screen = const PinRequestScreen();
        break;
      case "Pin Transfer":
        screen = const PinTransferScreen();
        break;
      default:
        screen = const PinListScreen();
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

}



