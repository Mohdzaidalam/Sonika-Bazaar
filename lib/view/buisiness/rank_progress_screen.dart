import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class RankProgressScreen extends StatelessWidget {
  const RankProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rank Progress"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        actions: const [
          Icon(Icons.info_outline),
          SizedBox(width: 12),
          Icon(Icons.refresh),
          SizedBox(width: 12),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCurrentRankHeader(),

          const SizedBox(height: 16),

          // Rank list
          _buildRankItem(
            rank: "Bronze",
            zv: 0,
            requiredZv: 8000,
            index: 1,
            achieved: false,
            expanded: false,
          ),
          _buildRankItem(
            rank: "Silver",
            zv: 0,
            requiredZv: 40000,
            index: 2,
            achieved: false,
            expanded: true,
            benefits: const [
              "Smart Phone Fund DP 8000 (4x2000)",
              "Free Entry in ZEP",
              "1.5% Daily Royalty",
              "Team Support Bonus Daily 2%",
            ],
          ),
          _buildRankItem(
            rank: "Gold",
            zv: 0,
            requiredZv: 160000,
            index: 3,
            achieved: false,
            expanded: false,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentRankHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red.shade600,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Current Rank",
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 4),
          const Text(
            "Bronze",
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Journey Progress", style: TextStyle(color: Colors.white)),
              Text("Next: Silver", style: TextStyle(color: Colors.white)),
            ],
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(
            value: 0.0,
            color: Colors.white,
            backgroundColor: Colors.white30,
          ),
          const SizedBox(height: 4),
          const Text("0/7 Ranks", style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildRankItem({
    required String rank,
    required int zv,
    required int requiredZv,
    required int index,
    required bool achieved,
    required bool expanded,
    List<String>? benefits,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: ExpansionTile(
        initiallyExpanded: expanded,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.red.shade100,
              child: Text("$index"),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rank,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  achieved ? "Achieved" : "Not achieved",
                  style: TextStyle(color: achieved ? Colors.green : Colors.grey),
                ),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                "$zv ZV",
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Required: $requiredZv ZV", style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: zv / requiredZv,
                backgroundColor: Colors.grey[300],
                color: Colors.red,
              ),
              const SizedBox(height: 2),
              Text("${((zv / requiredZv) * 100).toStringAsFixed(1)}%", style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
        children: benefits != null
            ? [
          const Divider(),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Rank Benefits", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          ...benefits.map(
                (b) => Row(
              children: [
                const Icon(Icons.fiber_manual_record, size: 8, color: Colors.red),
                const SizedBox(width: 8),
                Expanded(child: Text(b)),
              ],
            ),
          ),
        ]
            : [],
      ),
    );
  }
}
