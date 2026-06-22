import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class LeaderboardPage extends ConsumerWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Leaderboard'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Class'),
              Tab(text: 'Subject'),
              Tab(text: 'Global'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _LeaderboardTab(type: 'Class'),
            _LeaderboardTab(type: 'Subject'),
            _LeaderboardTab(type: 'Global'),
          ],
        ),
      ),
    );
  }
}

class _LeaderboardTab extends StatelessWidget {
  final String type;
  const _LeaderboardTab({required this.type});

  @override
  Widget build(BuildContext context) {
    // Mock data - replace with actual API call
    final leaders = [
      {'rank': 1, 'name': 'John Doe', 'score': 2850, 'avatar': 'JD'},
      {'rank': 2, 'name': 'Jane Smith', 'score': 2720, 'avatar': 'JS'},
      {'rank': 3, 'name': 'Bob Johnson', 'score': 2650, 'avatar': 'BJ'},
      {'rank': 4, 'name': 'Alice Williams', 'score': 2580, 'avatar': 'AW'},
      {'rank': 5, 'name': 'Charlie Brown', 'score': 2450, 'avatar': 'CB'},
      {'rank': 6, 'name': 'Diana Prince', 'score': 2380, 'avatar': 'DP'},
      {'rank': 7, 'name': 'Edward King', 'score': 2290, 'avatar': 'EK'},
      {'rank': 8, 'name': 'Fiona Green', 'score': 2150, 'avatar': 'FG'},
      {'rank': 9, 'name': 'George Hill', 'score': 2080, 'avatar': 'GH'},
      {'rank': 10, 'name': 'Hannah White', 'score': 1990, 'avatar': 'HW'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: leaders.length,
      itemBuilder: (context, index) {
        final leader = leaders[index];
        return _buildLeaderCard(
          context,
          rank: leader['rank'] as int,
          name: leader['name'] as String,
          score: leader['score'] as int,
          avatar: leader['avatar'] as String,
        );
      },
    );
  }

  Widget _buildLeaderCard(
    BuildContext context, {
    required int rank,
    required String name,
    required int score,
    required String avatar,
  }) {
    Color rankColor;
    IconData rankIcon;

    switch (rank) {
      case 1:
        rankColor = Colors.amber;
        rankIcon = Icons.emoji_events;
        break;
      case 2:
        rankColor = Colors.grey;
        rankIcon = Icons.military_tech;
        break;
      case 3:
        rankColor = Colors.brown;
        rankIcon = Icons.workspace_premium;
        break;
      default:
        rankColor = AppTheme.primaryColor;
        rankIcon = Icons.person;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: rankColor.withOpacity(0.1),
          child: rank <= 3
              ? Icon(rankIcon, color: rankColor)
              : Text(
                  rank.toString(),
                  style: TextStyle(
                    color: rankColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        title: Text(name),
        subtitle: Text('$score points'),
        trailing: CircleAvatar(
          backgroundColor: AppTheme.primaryColor,
          child: Text(
            avatar,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
