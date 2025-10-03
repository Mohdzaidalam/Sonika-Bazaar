import 'package:flutter/material.dart';

import '../../provider/business_api_provider.dart';

class TotalDeactiveScreen extends StatelessWidget {
  const TotalDeactiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = BusinessApiProvider();

    return Scaffold(
      appBar: AppBar(title: const Text("Total Deactive")),
      body: FutureBuilder<List<dynamic>>(
        future: apiProvider.fetchTotalDeactive(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final members = snapshot.data ?? [];
          if (members.isEmpty) {
            return const Center(child: Text("No Deactive Members Found"));
          }
          return ListView.builder(
            itemCount: members.length,
            itemBuilder: (context, i) {
              final m = members[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.redAccent.shade100,
                    child: Text(m['level'].toString()),
                  ),
                  title: Text(m['name'] ?? ''),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("User Code: ${m['user_code']}"),
                      Text("Email: ${m['email']}"),
                      Text("Mobile: ${m['mobile']}"),
                      Text("Paid: ${m['paid_status'] == "1" ? "Yes" : "No"}"),
                    ],
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
