import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import '../../provider/business_api_provider.dart';


import 'package:flutter/material.dart';
import '../../widgets/member_card_widget.dart';


class DirectDownlineScreen extends StatelessWidget {
  const DirectDownlineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = BusinessApiProvider();

    return Scaffold(
      appBar: AppBar(title: const Text("Direct Downline")),
      body: FutureBuilder<List<dynamic>>(
        future: apiProvider.fetchDirectDownline(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data found"));
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final m = data[index];
              return MemberCard(
                name: m['name'],
                userCode: m['user_code'],
                email: m['email'],
                mobile: m['mobile'],
                level: m['level'],
                paidStatus: m['paid_status'],
              );
            },
          );
        },
      ),
    );
  }
}

