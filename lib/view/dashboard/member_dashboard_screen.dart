
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../api_model/dashboard_data_model.dart';
import '../../provider/business_api_provider.dart';


class MemberDashboardScreen extends StatefulWidget {
  const MemberDashboardScreen({super.key});

  @override
  State<MemberDashboardScreen> createState() => _MemberDashboardScreenState();
}

class _MemberDashboardScreenState extends State<MemberDashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BusinessApiProvider>().fetchDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);
    final data = provider.dashBoardDataModel!.data!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<BusinessApiProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      provider.errorMessage!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      provider.fetchDashboardData();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          if (provider.dashBoardDataModel?.data == null) {
            return const Center(
              child: Text('No data available'),
            );
          }

          final data = provider.dashBoardDataModel!.data!;

          return RefreshIndicator(
            onRefresh: () => provider.fetchDashboardData(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Section
                  _buildWelcomeSection(data),
                  const SizedBox(height: 24),
                  _buildBusinessStatistics(data),
                  // Wallet Overview - New dedicated section
                  _buildWalletOverview(data),
                  const SizedBox(height: 24),

                  // Today's Income
                  _buildTodayIncomeCard(data),
                  const SizedBox(height: 24),

                  // Income Overview
                  _buildIncomeOverview(data),
                  const SizedBox(height: 24),

                  // Member Statistics
                  _buildMemberStatistics(data),
                  const SizedBox(height: 24),

                  // System Messages
                  _buildSystemMessages(data),

                  _buildServicesGrid(data),
                  const SizedBox(height: 24),

                  // Testimonials
                  if (data.testimonialList != null && data.testimonialList!.isNotEmpty)
                    _buildTestimonials(data),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeSection(DashBoardDataModelData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pinkAccent.shade400, Colors.pinkAccent.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade200,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome Back!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (data.loggedUser?.name != null)
                      Text(
                        data.loggedUser!.name!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (data.rank != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Rank: ${data.rank}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Wallet overview section with proper data access
  Widget _buildWalletOverview(DashBoardDataModelData data) {
    final loggedUser = data.loggedUser;
    if (loggedUser == null) return const SizedBox.shrink();

    // Parse wallet balances safely
    final walletBalance = double.tryParse(loggedUser.walletBalance?.toString() ?? '0') ?? 0;
    final reserveWalletBalance = double.tryParse(loggedUser.reserveWalletBalance?.toString() ?? '0') ?? 0;
    final rechargeBalance = double.tryParse(loggedUser.rechargeBalance?.toString() ?? '0') ?? 0;
    final commissionWalletBalance = double.tryParse(loggedUser.commisionWalletBalance?.toString() ?? '0') ?? 0;
    final aepsWalletBalance = double.tryParse(loggedUser.aepsWalletBalance?.toString() ?? '0') ?? 0;
    final pointWalletBalance = double.tryParse(loggedUser.pointWalletBalance?.toString() ?? '0') ?? 0;
    final tdsBalance = double.tryParse(loggedUser.tdsBalance?.toString() ?? '0') ?? 0;
    final serviceBalance = double.tryParse(loggedUser.serviceBalance?.toString() ?? '0') ?? 0;
    final loanBalance = double.tryParse(loggedUser.loanBalance?.toString() ?? '0') ?? 0;

    // Calculate total wallet balance
    final totalWallet = walletBalance + reserveWalletBalance + rechargeBalance +
        commissionWalletBalance + aepsWalletBalance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Wallet Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // Total Wallet Balance - Featured Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo.shade400, Colors.indigo.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.shade200,
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Wallet Balance',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '₹${totalWallet.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // Add wallet details or transaction history navigation
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white70,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Wallet Breakdown - First Row
        Row(
          children: [
            _buildWalletDetailCard(
              'Main Wallet',
              '₹${walletBalance.toStringAsFixed(2)}',
              Icons.account_balance,
              Colors.green,
              'Primary balance',
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildWalletDetailCard(
                'Commission Wallet',
                '₹${commissionWalletBalance.toStringAsFixed(2)}',
                Icons.monetization_on,
                Colors.orange,
                'Earnings',
              ),
            ),
            // Expanded(
            //   child: _buildWalletDetailCard(
            //     'Reserve Wallet',
            //     '₹${reserveWalletBalance.toStringAsFixed(2)}',
            //     Icons.savings,
            //     Colors.blue,
            //     'Reserved funds',
            //   ),
            // ),
          ],
        ),

        const SizedBox(height: 12),

        // Wallet Breakdown - Second Row
        Row(
          children: [

            const SizedBox(width: 12),
            // Expanded(
            //   child: _buildWalletDetailCard(
            //     'Recharge Balance',
            //     '₹${rechargeBalance.toStringAsFixed(2)}',
            //     Icons.phone_android,
            //     Colors.purple,
            //     'For recharges',
            //   ),
            // ),
          ],
        ),

        const SizedBox(height: 12),

        const SizedBox(height: 16),

        // Additional Balances
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.purple.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.stars,
                        color: Colors.purple.shade700,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Point Balance',
                            style: TextStyle(
                              color: Colors.purple.shade700,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${pointWalletBalance.toStringAsFixed(0)} Points',
                            style: TextStyle(
                              color: Colors.purple.shade900,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),

          ],
        ),
      ],
    );
  }

  Widget _buildWalletDetailCard(String title, String amount, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayIncomeCard(DashBoardDataModelData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade400, Colors.green.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.shade200,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.today,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              const Text(
                'Today\'s Income',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '₹${data.todayTotalIncome ?? 0}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeOverview(DashBoardDataModelData data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Income Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildIncomeCard(
              'Direct Income',
              '₹${data.directIncome ?? 0}',
              Icons.trending_up,
              Colors.blue,
            ),
            // _buildIncomeCard(
            //   'Level Income',
            //   '₹${data.levelIncome ?? 0}',
            //   Icons.layers,
            //   Colors.orange,
            // ),
            // _buildIncomeCard(
            //   'Activation Income',
            //   '₹${data.activationIncome ?? 0}',
            //   Icons.verified_user,
            //   Colors.green,
            // ),
            // _buildIncomeCard(
            //   'Pool Income',
            //   '₹${data.totalPoolIncome ?? 0}',
            //   Icons.pool,
            //   Colors.purple,
            // ),
            // _buildIncomeCard(
            //   'Recharge Income',
            //   '₹${data.totalRechargeIncome ?? 0}',
            //   Icons.phone_android,
            //   Colors.indigo,
            // ),
            _buildIncomeCard(
              'Total Income',
              '₹${data.totalIncome ?? 0}',
              Icons.account_balance_wallet,
              Colors.green,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIncomeCard(String title, String amount, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 1,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  // Member Statistics Section - Using existing LoggedUser fields
  Widget _buildMemberStatistics(DashBoardDataModelData data) {
    final loggedUser = data.loggedUser;
    if (loggedUser == null) return const SizedBox.shrink();

    // Using existing LoggedUser fields where available
    final totalOpenLevel = int.tryParse(loggedUser.totalOpenLevel ?? '0') ?? 0;
    final memberLimit = loggedUser.memberLimit?.toString() ?? 'No limit';
    final paidStatus = loggedUser.paidStatus == '1';
    final currentRank = loggedUser.currentRank ?? 'No Rank';
    final currentLevel = loggedUser.currentLevelId ?? '1';

    // Business data from existing fields
    final leftBusiness = double.tryParse(loggedUser.lastTotalLeftBusiness ?? '0') ?? 0;
    final rightBusiness = double.tryParse(loggedUser.lastTotalRightBusiness ?? '0') ?? 0;
    final totalBusiness = leftBusiness + rightBusiness;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Member & Business Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // Member Status Featured Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: paidStatus
                  ? [Colors.green.shade400, Colors.green.shade700]
                  : [Colors.orange.shade400, Colors.orange.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: paidStatus
                    ? Colors.green.shade200
                    : Colors.orange.shade200,
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  paidStatus ? Icons.verified_user : Icons.pending,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Member Status',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      paidStatus ? 'PAID MEMBER' : 'UNPAID MEMBER',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rank: $currentRank',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),



        // Business breakdown
        if (leftBusiness > 0 || rightBusiness > 0)
          Row(
            children: [
              Expanded(
                child: _buildBusinessCard(
                  'Left Business',
                  '₹${leftBusiness.toStringAsFixed(2)}',
                  Icons.trending_down,
                  Colors.purple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildBusinessCard(
                  'Right Business',
                  '₹${rightBusiness.toStringAsFixed(2)}',
                  Icons.trending_up,
                  Colors.teal,
                ),
              ),
            ],
          ),
      ],
    );
  }

  // Missing method - Member Stat Card
  Widget _buildMemberStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 2,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessCard(String title, String amount, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemMessages(DashBoardDataModelData data) {
    final messages = <Widget>[];

    if (data.systemMessage != null && data.systemMessage!.isNotEmpty) {
      messages.add(_buildMessageCard(
        data.systemMessage!,
        Colors.blue,
        Icons.info,
        'System Message',
      ));
    }

    if (data.systemInfo != null && data.systemInfo!.isNotEmpty) {
      messages.add(_buildMessageCard(
        data.systemInfo!,
        Colors.green,
        Icons.info_outline,
        'System Info',
      ));
    }

    if (data.systemWarning != null && data.systemWarning!.isNotEmpty) {
      messages.add(_buildMessageCard(
        data.systemWarning!,
        Colors.orange,
        Icons.warning,
        'System Warning',
      ));
    }

    if (messages.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'System Notifications',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...messages,
      ],
    );
  }

  Widget _buildMessageCard(String message, Color color, IconData icon, String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesGrid(DashBoardDataModelData data) {
    final services = [
      {
        'name': 'Mobile Postpaid',
        // 'count': data.mobilePostpaidBillerList?.length ?? 0,
        // 'icon': Icons.phone_android
      },

      {
        'name': 'DTH',
        // 'count': data.dthBillerList?.length ?? 0,
        // 'icon': Icons.tv
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Available Services',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    service['icon'] as IconData,
                    size: 28,
                    color: Colors.blue.shade600,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service['name'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${service['count']} items',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
  Widget _buildBusinessStatistics(DashBoardDataModelData data) {
    final loggedUser = data.loggedUser;

    final stats = [
      {'title': 'Total Member', 'value': '${data.totalMembers ?? 0}'},
      {'title': 'Paid Members (500)', 'value': '${data.totalPaidMembers ?? 0}'},
      {'title': 'Paid Members (300)', 'value': '${data.totalPaidMembers2 ?? 0}'},
      {'title': 'Unpaid Members', 'value': '${data.totalUnpaidMembers ?? 0}'},
      {'title': '5 Direct Above', 'value': '${data.fiveDirectAboveMember ?? 0}'},
      {'title': 'Wallet Balance', 'value': '₹${loggedUser?.walletBalance ?? '0'}'},
      {'title': 'Commission Wallet', 'value': '₹${loggedUser?.commisionWalletBalance ?? '0'}'},
      {'title': 'Point Balance', 'value': '₹${loggedUser?.pointWalletBalance ?? '0'}'},
      {'title': 'Direct Income', 'value': '₹${data.directIncome ?? 0}'},
      {'title': 'Level Income', 'value': '₹${data.levelIncome ?? 0}'},
      {'title': 'Pool Income', 'value': '₹${data.totalPoolIncome ?? 0}'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Business Statistics',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),

        // Horizontal scrollable cards
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: stats.map((stat) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _buildStatCard(stat['title']!, stat['value']!),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Container(
      width: 160, // fixed width for consistency
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1A4B5C),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildTestimonials(DashBoardDataModelData data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Testimonials',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: data.testimonialList?.length ?? 0,
            itemBuilder: (context, index) {
              final testimonial = data.testimonialList![index];
              return Container(
                width: 280,
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: testimonial.profileImage != null
                              ? NetworkImage(testimonial.profileImage!)
                              : null,
                          child: testimonial.profileImage == null
                              ? const Icon(Icons.person)
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                testimonial.name ?? 'Anonymous',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '${testimonial.city ?? ''}, ${testimonial.country ?? ''}',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Text(
                        testimonial.message ?? '',
                        style: const TextStyle(fontSize: 13),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}