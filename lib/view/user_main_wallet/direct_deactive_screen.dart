import 'package:flutter/material.dart';

import '../../provider/business_api_provider.dart';
import '../../widgets/member_card_widget.dart';




class DirectDeactiveScreen extends StatelessWidget {
  const DirectDeactiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = BusinessApiProvider();

    return Scaffold(
      appBar: AppBar(title: const Text("Direct Deactive")),
      body: FutureBuilder<List<dynamic>>(
        future: apiProvider.fetchDirectDeactive(),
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
