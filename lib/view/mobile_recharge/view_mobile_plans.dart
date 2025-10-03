import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';

class ViewMobilePlan extends StatelessWidget {
  final String operatorCode;
  final String operatorCircle;

  const ViewMobilePlan({
    super.key,
    required this.operatorCode,
    required this.operatorCircle,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile Plans'),
      ),
      body: FutureBuilder<bool>(
        future: provider.viewMobilePlans(
          offerOperator: operatorCode,
          offerCircle: operatorCircle,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError || snapshot.data == false) {
            return Center(
              child: Text(provider.errorMessage ?? 'Something went wrong'),
            );
          } else {
            final plansData = provider.viewMobilePlansModel?.data;
            if (plansData == null) {
              return const Center(child: Text('No plans found.'));
            }

            final allPlans = [
              ...plansData.topup,
              ...plansData.the3G4G,
              ...plansData.roaming,
              ...plansData.combo,
            ];

            if (allPlans.isEmpty) {
              return const Center(child: Text('No plans available.'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: allPlans.length,
              itemBuilder: (_, index) {
                final plan = allPlans[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text('₹${plan.rs ?? ''}'),
                    subtitle: Text(
                        '${plan.desc ?? ''}\nValidity: ${plan.validity ?? ''}'),
                    trailing: Text(plan.lastUpdate ?? ''),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
