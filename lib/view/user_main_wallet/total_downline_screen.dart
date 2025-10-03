import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:rechargeapp/view/user_main_wallet/total_downline_detail_screen.dart';
import '../../provider/business_api_provider.dart';


class TotalDownlineScreen extends StatelessWidget {
  const TotalDownlineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = BusinessApiProvider();

    return Scaffold(
      appBar: AppBar(title: const Text("Total Downline")),
      body: FutureBuilder<List<dynamic>>(
        future: apiProvider.fetchTotalDownline(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final data = snapshot.data ?? [];
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              final m = data[i];
              return Card(

                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TotalDownlineDetailScreen(
                          id: "41023", // static ID for now
                          level: m['level'],
                        ),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: Colors.pinkAccent.shade100,
                    child: Text(m['level'].toString()),
                  ),
                  title: Text("Level ${m['level']}"),
                  subtitle: Text("Total Members: ${m['totalMember']}"),
                  trailing: const Icon(Icons.group, color: Colors.pinkAccent),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
