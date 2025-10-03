import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';
class RankwiseTeamListDetailScreen extends StatelessWidget {
  final String rankId;
  final String rankName;

  const RankwiseTeamListDetailScreen({
    super.key,
    required this.rankId,
    required this.rankName,
  });

  @override
  Widget build(BuildContext context) {
    final api = Provider.of<BusinessApiProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text("Team - $rankName")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: api.getRankTeamList( rankId: rankId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data!;
          if (!(data["status"] as bool)) {
            return const Center(child: Text("No data found"));
          }

          final List<dynamic> teamList =
          List.from(data["message"]["data"] ?? []);

          if (teamList.isEmpty) {
            return const Center(child: Text("No members in this rank"));
          }

          return ListView.builder(
            itemCount: teamList.length,
            itemBuilder: (context, index) {
              final member = teamList[index];
              return Card(
                child: ListTile(
                  title: Text(member["name"] ?? "Unknown"),
                  subtitle: Text("ID: ${member["id"] ?? "-"}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

