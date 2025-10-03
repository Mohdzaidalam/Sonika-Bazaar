import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/view/user_main_wallet/rankwise_team_list_detail_screen.dart';

import '../../provider/business_api_provider.dart';

class RankWiseTeamScreen extends StatelessWidget {
  const RankWiseTeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = Provider.of<BusinessApiProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Rank Wise Team")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: api.getRankWiseList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data!;
          if (!(data["status"] as bool)) {
            return const Center(child: Text("No ranks found"));
          }

          final ranks = Map<String, dynamic>.from(data["message"]["rank"]);

          return ListView.builder(
            itemCount: ranks.length,
            itemBuilder: (context, index) {
              final key = ranks.keys.elementAt(index);
              final value = ranks[key];

              return ListTile(
                title: Text(value.toString()),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RankwiseTeamListDetailScreen(
                        rankId: key,
                        rankName: value,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
