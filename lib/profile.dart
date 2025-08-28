import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math' as math;

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool _showAllTopics = false;

  // Generate heatmap data for a platform
  static List<List<int>> _generateHeatmapData(int seed, double intensity) {
    final random = math.Random(seed);
    return List.generate(
        52,
        (week) => List.generate(7, (day) {
              // Weekend pattern (less activity on weekends)
              final isWeekend = day == 0 || day == 6;
              final baseActivity = isWeekend ? 0.3 : 1.0;
              final activity =
                  (random.nextDouble() * intensity * baseActivity * 5).round();
              return math.min(activity, 4);
            }));
  }

  final Map<String, dynamic> profileData = {
    'name': 'Alex Johnson',
    'title': 'Senior Software Engineer',
    'location': 'San Francisco, CA',
    'joinDate': 'Jan 2022',
    'leetcode': {
      'username': 'alex_codes',
      'totalSolved': 450,
      'easy': 180,
      'medium': 220,
      'hard': 50,
      'ranking': 12500,
      'streak': 15,
      'acceptanceRate': 68.5,
      'monthlyProgress': [20, 35, 28, 42, 38, 45, 52, 48, 55, 62, 58, 65],
    },
    'github': {
      'username': 'alexjohnson',
      'repositories': 25,
      'followers': 120,
      'following': 80,
      'contributions': 1250,
      'stars': 340,
      'currentStreak': 12,
    },
    'geeksforgeeks': {
      'username': 'alex_gfg',
      'problemsSolved': 320,
      'articles': 5,
      'score': 1850,
      'rank': 'Expert',
    },
    'codingStats': {
      'totalProblems': 770,
      'totalSubmissions': 1125,
      'acceptanceRate': 68.4,
      'languages': ['Python', 'Java', 'C++', 'JavaScript', 'Dart'],
      'languageStats': [30, 25, 20, 15, 10],
      'contestsParticipated': 45,
      'contestRating': 1650,
    },
    'topicStats': [
      {
        'name': 'Arrays',
        'solved': 85,
        'total': 120,
        'difficulty': 'Easy',
        'icon': '🔢'
      },
      {
        'name': 'Dynamic Programming',
        'solved': 45,
        'total': 80,
        'difficulty': 'Hard',
        'icon': '🧠'
      },
      {
        'name': 'Trees',
        'solved': 62,
        'total': 90,
        'difficulty': 'Medium',
        'icon': '🌳'
      },
      {
        'name': 'Graphs',
        'solved': 38,
        'total': 65,
        'difficulty': 'Hard',
        'icon': '🕸️'
      },
      {
        'name': 'Strings',
        'solved': 72,
        'total': 95,
        'difficulty': 'Easy',
        'icon': '📝'
      },
      {
        'name': 'Linked Lists',
        'solved': 28,
        'total': 35,
        'difficulty': 'Medium',
        'icon': '🔗'
      },
      {
        'name': 'Binary Search',
        'solved': 35,
        'total': 45,
        'difficulty': 'Medium',
        'icon': '🔍'
      },
      {
        'name': 'Backtracking',
        'solved': 22,
        'total': 40,
        'difficulty': 'Hard',
        'icon': '↩️'
      },
      {
        'name': 'Sorting',
        'solved': 18,
        'total': 25,
        'difficulty': 'Easy',
        'icon': '📊'
      },
      {
        'name': 'Hash Tables',
        'solved': 42,
        'total': 55,
        'difficulty': 'Medium',
        'icon': '#️⃣'
      },
    ],
    'achievements': [
      {
        'title': 'LeetCode Weekly Contest Top 10%',
        'icon': '🏆',
        'date': 'Dec 2023'
      },
      {
        'title': 'GeeksforGeeks 30-day Streak',
        'icon': '🔥',
        'date': 'Nov 2023'
      },
      {'title': 'GitHub Arctic Code Vault', 'icon': '❄️', 'date': 'Oct 2023'},
      {'title': '100+ Hard Problems Solved', 'icon': '💪', 'date': 'Sep 2023'},
      {'title': 'Monthly Challenge Winner', 'icon': '🥇', 'date': 'Aug 2023'},
    ],
    'badges': [
      {
        'title': 'Contest Winner',
        'platform': 'LeetCode',
        'color': Color(0xFFFFA116),
        'icon': '🏆',
        'date': 'Dec 2023'
      },
      {
        'title': 'Problem Solver',
        'platform': 'LeetCode',
        'color': Color(0xFFFFA116),
        'icon': '⚡',
        'date': 'Nov 2023'
      },
      {
        'title': 'Arctic Code Vault',
        'platform': 'GitHub',
        'color': Color(0xFF24292F),
        'icon': '❄️',
        'date': 'Oct 2023'
      },
      {
        'title': 'Top Contributor',
        'platform': 'GitHub',
        'color': Color(0xFF24292F),
        'icon': '⭐',
        'date': 'Sep 2023'
      },
      {
        'title': 'Expert Rank',
        'platform': 'GeeksforGeeks',
        'color': Color(0xFF2F8D46),
        'icon': '🎯',
        'date': 'Aug 2023'
      },
      {
        'title': 'Article Writer',
        'platform': 'GeeksforGeeks',
        'color': Color(0xFF2F8D46),
        'icon': '📝',
        'date': 'Jul 2023'
      },
    ],
    'heatmapData': {
      'leetcode': _generateHeatmapData(42, 0.8), // High activity on LeetCode
      'github': _generateHeatmapData(123, 0.7), // Consistent GitHub activity
      'geeksforgeeks': _generateHeatmapData(84, 0.6), // Moderate GFG activity
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // _buildAppBar(),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildMergedProfileCard(),
                  const SizedBox(height: 16),
                  _buildBadgesSection(),
                  const SizedBox(height: 20),
                  _buildChartsSection(),
                  const SizedBox(height: 20),
                  _buildTopicMastery(),
                  const SizedBox(height: 20),
                  _buildPlatformsSection(),
                  const SizedBox(height: 20),
                  _buildActivityHeatmaps(),
                  const SizedBox(height: 20),
                  _buildAchievements(),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 80,
      floating: false,
      pinned: true,
      backgroundColor: const Color(0xFFFBFBFB),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Coding Profile',
          style: TextStyle(
            color: Color(0xFF334155),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFFBFBFB),
            border: Border(
              bottom: BorderSide(
                color: Color(0xFFF1F5F9),
                width: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Minimal avatar
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    profileData['name'][0],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3B82F6),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profileData['name'],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'PRO',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3B82F6),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      profileData['title'],
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      profileData['location'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              // Status indicator
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildMinimalProfileStat('Problems',
                    '${profileData['codingStats']['totalProblems']}'),
              ),
              Expanded(
                child: _buildMinimalProfileStat(
                    'Streak', '${profileData['leetcode']['streak']}d'),
              ),
              Expanded(
                child: _buildMinimalProfileStat(
                    'Rating', '${profileData['codingStats']['contestRating']}'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String emoji, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalProfileStat(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF3B82F6).withOpacity(0.04),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3B82F6),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: const Color(0xFF3B82F6).withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMergedProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        children: [
          // Compact profile section
          Row(
            children: [
              // Better sized avatar for mobile
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    profileData['name'][0],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3B82F6),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profileData['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 1),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3B82F6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'PRO',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3B82F6),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      profileData['title'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    Text(
                      '${profileData['location']} • Joined ${profileData['joinDate']}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              // Compact status
              Column(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Active',
                    style: TextStyle(
                      fontSize: 8,
                      color: Color(0xFF10B981),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Mobile-optimized stats
          LayoutBuilder(
            builder: (context, constraints) {
              // For mobile, use 2x2 grid for better readability
              if (constraints.maxWidth < 450) {
                return Column(
                  children: [
                    Row(
                      children: [
                        _buildMobileOptimizedStat(
                            'Problems',
                            '${profileData['codingStats']['totalProblems']}',
                            const Color(0xFF3B82F6)),
                        const SizedBox(width: 10),
                        _buildMobileOptimizedStat(
                            'Streak',
                            '${profileData['leetcode']['streak']}d',
                            const Color(0xFF10B981)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildMobileOptimizedStat(
                            'Rating',
                            '${profileData['codingStats']['contestRating']}',
                            const Color(0xFFF59E0B)),
                        const SizedBox(width: 10),
                        _buildMobileOptimizedStat(
                            'Acceptance',
                            '${profileData['codingStats']['acceptanceRate']}%',
                            const Color(0xFF8B5CF6)),
                      ],
                    ),
                  ],
                );
              } else {
                // For larger screens, use single row
                return Row(
                  children: [
                    _buildCompactStat(
                        'Problems',
                        '${profileData['codingStats']['totalProblems']}',
                        const Color(0xFF3B82F6)),
                    _buildCompactStat(
                        'Streak',
                        '${profileData['leetcode']['streak']}d',
                        const Color(0xFF10B981)),
                    _buildCompactStat(
                        'Rating',
                        '${profileData['codingStats']['contestRating']}',
                        const Color(0xFFF59E0B)),
                    _buildCompactStat(
                        'Acceptance',
                        '${profileData['codingStats']['acceptanceRate']}%',
                        const Color(0xFF8B5CF6)),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCompactStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: color.withOpacity(0.04),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.1), width: 1),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileOptimizedStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.1), width: 1),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMergedStatCard(
      String emoji, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.1), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 14)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: isWide ? 4 : 2,
          childAspectRatio: isWide ? 1.3 : 1.4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _buildStatCard(
                '📤',
                'Submissions',
                '${profileData['codingStats']['totalSubmissions']}',
                const Color(0xFF3B82F6)),
            _buildStatCard(
                '✅',
                'Acceptance',
                '${profileData['codingStats']['acceptanceRate']}%',
                const Color(0xFF10B981)),
            _buildStatCard(
                '🏅',
                'Contests',
                '${profileData['codingStats']['contestsParticipated']}',
                const Color(0xFFF59E0B)),
            _buildStatCard(
                '💻',
                'Languages',
                '${profileData['codingStats']['languages'].length}',
                const Color(0xFF8B5CF6)),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(String emoji, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        if (isWide) {
          return Row(
            children: [
              Expanded(child: _buildProgressChart()),
              const SizedBox(width: 16),
              Expanded(child: _buildLanguageChart()),
            ],
          );
        } else {
          return Column(
            children: [
              _buildProgressChart(),
              const SizedBox(height: 16),
              _buildLanguageChart(),
            ],
          );
        }
      },
    );
  }

  Widget _buildProgressChart() {
    final monthlyProgress =
        profileData['leetcode']['monthlyProgress'] as List<int>;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📈', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              const Text(
                'Monthly Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '+${monthlyProgress.last - monthlyProgress[monthlyProgress.length - 2]}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF16A34A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 120,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: monthlyProgress.asMap().entries.map((entry) {
                      return FlSpot(
                          entry.key.toDouble(), entry.value.toDouble());
                    }).toList(),
                    isCurved: true,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
                    ),
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.white,
                          strokeWidth: 2,
                          strokeColor: const Color(0xFF3B82F6),
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF3B82F6).withOpacity(0.1),
                          const Color(0xFF8B5CF6).withOpacity(0.05),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
                minX: 0,
                maxX: 11,
                minY: 0,
                maxY: monthlyProgress.reduce(math.max).toDouble() + 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageChart() {
    final languages = profileData['codingStats']['languages'] as List<String>;
    final languageStats =
        profileData['codingStats']['languageStats'] as List<int>;
    final colors = [
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFF8B5CF6),
      const Color(0xFFEF4444),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('🌐', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text(
                'Languages',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 100,
                  child: PieChart(
                    PieChartData(
                      sections: languageStats.asMap().entries.map((entry) {
                        return PieChartSectionData(
                          value: entry.value.toDouble(),
                          color: colors[entry.key],
                          radius: 35,
                          showTitle: false,
                        );
                      }).toList(),
                      sectionsSpace: 2,
                      centerSpaceRadius: 25,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 3,
                child: Column(
                  children: languages.asMap().entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: colors[entry.key],
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF374151),
                              ),
                            ),
                          ),
                          Text(
                            '${languageStats[entry.key]}%',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopicMastery() {
    final topicStats = profileData['topicStats'] as List<Map<String, dynamic>>;
    topicStats.sort((a, b) =>
        (b['solved'] / b['total']).compareTo(a['solved'] / a['total']));

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Simple header
          Row(
            children: [
              const Text(
                'Topic Mastery',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const Spacer(),
              Text(
                '${topicStats.length} topics',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Clean topic list - show 5 initially, all when expanded
          ...topicStats
              .take(_showAllTopics ? topicStats.length : 5)
              .map((topic) => _buildSimpleTopicItem(topic))
              .toList(),

          // Show more/less button
          if (topicStats.length > 5) ...[
            const SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showAllTopics = !_showAllTopics;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B82F6).withOpacity(0.06),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: const Color(0xFF3B82F6).withOpacity(0.1)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _showAllTopics
                            ? 'Show less'
                            : 'Show ${topicStats.length - 5} more',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF3B82F6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _showAllTopics
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: 16,
                        color: const Color(0xFF3B82F6),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTopicItem(Map<String, dynamic> topic) {
    final progress = topic['solved'] / topic['total'];
    final percentage = (progress * 100).round();
    final difficultyColor = _getDifficultyColor(topic['difficulty']);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            children: [
              Text(topic['icon'], style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  topic['name'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: difficultyColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  topic['difficulty'],
                  style: TextStyle(
                    fontSize: 10,
                    color: difficultyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${topic['solved']}/${topic['total']}',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$percentage%',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: const Color(0xFFE5E7EB),
            valueColor: AlwaysStoppedAnimation<Color>(difficultyColor),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return const Color(0xFF10B981);
      case 'Medium':
        return const Color(0xFFF59E0B);
      case 'Hard':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF64748B);
    }
  }

  Widget _buildPlatformsSection() {
    return Column(
      children: [
        _buildMinimalLeetCodeCard(),
        const SizedBox(height: 16),
        _buildMinimalGitHubCard(),
        const SizedBox(height: 16),
        _buildMinimalGeeksforGeeksCard(),
      ],
    );
  }

  Widget _buildPlatformCard(
    String emoji,
    String platform,
    String username,
    List<Map<String, dynamic>> coloredStats,
    List<Map<String, dynamic>> normalStats,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 12),
              Text(
                platform,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Text(
                '@$username',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (coloredStats.isNotEmpty) ...[
            Row(
              children: coloredStats
                  .map((stat) => Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: (stat['color'] as Color).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                stat['value'],
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: stat['color'],
                                ),
                              ),
                              Text(
                                stat['label'],
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: normalStats
                .map((stat) => Column(
                      children: [
                        Text(
                          stat['value'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        Text(
                          stat['label'],
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityHeatmaps() {
    return Column(
      children: [
        _buildHeatmapCard(
          '🟠',
          'LeetCode Activity',
          'leetcode',
          profileData['heatmapData']['leetcode'] as List<List<int>>,
          const Color(0xFFF59E0B),
          '${profileData['leetcode']['totalSolved']} problems solved this year',
        ),
        const SizedBox(height: 16),
        _buildHeatmapCard(
          '⚫',
          'GitHub Activity',
          'github',
          profileData['heatmapData']['github'] as List<List<int>>,
          const Color(0xFF10B981),
          '${profileData['github']['contributions']} contributions this year',
        ),
        const SizedBox(height: 16),
        _buildHeatmapCard(
          '🟢',
          'GeeksforGeeks Activity',
          'geeksforgeeks',
          profileData['heatmapData']['geeksforgeeks'] as List<List<int>>,
          const Color(0xFF059669),
          '${profileData['geeksforgeeks']['problemsSolved']} problems solved this year',
        ),
      ],
    );
  }

  Widget _buildHeatmapCard(
    String emoji,
    String title,
    String platform,
    List<List<int>> heatmapData,
    Color baseColor,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: baseColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'This Year',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 16),
          _buildHeatmap(heatmapData, baseColor),
          const SizedBox(height: 12),
          _buildHeatmapLegend(baseColor),
        ],
      ),
    );
  }

  Widget _buildHeatmap(List<List<int>> heatmapData, Color baseColor) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month labels
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Row(
              children: List.generate(
                  12,
                  (index) => Container(
                        width: 44,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          months[index],
                          style: const TextStyle(
                            fontSize: 9,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )),
            ),
          ),
          const SizedBox(height: 6),
          // Heatmap grid with day labels
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Day labels
              Column(
                children: List.generate(
                    7,
                    (index) => Container(
                          height: 10,
                          width: 16,
                          margin: const EdgeInsets.only(bottom: 2),
                          alignment: Alignment.centerRight,
                          child: index % 2 == 1
                              ? Text(
                                  weekDays[index].substring(0, 1),
                                  style: const TextStyle(
                                    fontSize: 8,
                                    color: Color(0xFF64748B),
                                  ),
                                )
                              : null,
                        )),
              ),
              const SizedBox(width: 4),
              // Contribution squares
              Row(
                children: heatmapData
                    .map((week) => Column(
                          children: week
                              .asMap()
                              .entries
                              .map((entry) => Container(
                                    width: 10,
                                    height: 10,
                                    margin: const EdgeInsets.only(
                                        right: 2, bottom: 2),
                                    decoration: BoxDecoration(
                                      color: _getHeatmapColor(
                                          entry.value, baseColor),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ))
                              .toList(),
                        ))
                    .toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeatmapLegend(Color baseColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const Text(
          'Less',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(width: 6),
        ...List.generate(
            5,
            (index) => Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: _getHeatmapColor(index, baseColor),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )),
        const SizedBox(width: 6),
        const Text(
          'More',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Color _getHeatmapColor(int level, Color baseColor) {
    switch (level) {
      case 0:
        return const Color(0xFFE5E7EB);
      case 1:
        return baseColor.withOpacity(0.2);
      case 2:
        return baseColor.withOpacity(0.4);
      case 3:
        return baseColor.withOpacity(0.7);
      case 4:
        return baseColor;
      default:
        return const Color(0xFFE5E7EB);
    }
  }

  Widget _buildAchievements() {
    final achievements =
        profileData['achievements'] as List<Map<String, dynamic>>;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🏆', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              const Text(
                'Achievements',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${achievements.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFD97706),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...achievements
              .map((achievement) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              achievement['icon'],
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                achievement['title'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF374151),
                                ),
                              ),
                              Text(
                                achievement['date'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildMinimalTopicCard(Map<String, dynamic> topic) {
    final progress = topic['solved'] / topic['total'];
    final percentage = (progress * 100).round();
    final difficultyColor = _getDifficultyColor(topic['difficulty']);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: difficultyColor.withOpacity(0.04),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: difficultyColor.withOpacity(0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(topic['icon'], style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  topic['name'],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${topic['solved']}/${topic['total']}',
                style: TextStyle(
                  fontSize: 11,
                  color: difficultyColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '$percentage%',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: difficultyColor.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(difficultyColor),
            minHeight: 3,
            borderRadius: BorderRadius.circular(2),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleTopicItem(Map<String, dynamic> topic) {
    final difficultyColor = _getDifficultyColor(topic['difficulty']);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          // Topic name
          Expanded(
            child: Text(
              topic['name'],
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF334155),
              ),
            ),
          ),
          // Difficulty badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: difficultyColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              topic['difficulty'],
              style: TextStyle(
                fontSize: 9,
                color: difficultyColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Solved count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: difficultyColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '${topic['solved']} solved',
              style: TextStyle(
                fontSize: 12,
                color: difficultyColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgesSection() {
    final badges = profileData['badges'] as List<Map<String, dynamic>>;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Text(
                'Platform Badges',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const Spacer(),
              Text(
                '${badges.length} earned',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Show only first 4 badges
          LayoutBuilder(
            builder: (context, constraints) {
              final displayBadges = badges.take(4).toList();
              // Determine number of columns based on screen width
              int crossAxisCount = 2;
              double childAspectRatio = 1.3;

              if (constraints.maxWidth > 600) {
                crossAxisCount = 4;
                childAspectRatio = 1.1;
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: childAspectRatio,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: displayBadges.length,
                itemBuilder: (context, index) {
                  final badge = displayBadges[index];
                  return _buildBadgeCard(badge);
                },
              );
            },
          ),

          // Show more button if there are more than 4 badges
          if (badges.length > 4) ...[
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                onTap: () => _showAllBadgesDialog(context, badges),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B82F6).withOpacity(0.06),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: const Color(0xFF3B82F6).withOpacity(0.1)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View all ${badges.length} badges',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF3B82F6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.open_in_new,
                        size: 14,
                        color: Color(0xFF3B82F6),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showAllBadgesDialog(
      BuildContext context, List<Map<String, dynamic>> badges) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: const Color(0xFFFBFBFB),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            constraints: const BoxConstraints(
              maxWidth: 500,
              maxHeight: 600,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Dialog header
                Row(
                  children: [
                    const Text(
                      'All Platform Badges',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF334155),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close,
                        color: Color(0xFF64748B),
                        size: 20,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // All badges grid
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: badges.length,
                    itemBuilder: (context, index) {
                      final badge = badges[index];
                      return _buildBadgeCard(badge);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBadgeCard(Map<String, dynamic> badge) {
    final color = badge['color'] as Color;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.1), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Badge icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                badge['icon'],
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Badge title
          Text(
            badge['title'],
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Platform name
          Text(
            badge['platform'],
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalLeetCodeCard() {
    final leetcode = profileData['leetcode'];
    final totalSolved = leetcode['totalSolved'];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Clean header
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFA116).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    'LC',
                    style: TextStyle(
                      color: Color(0xFFFFA116),
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'LeetCode',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF334155),
                      ),
                    ),
                    Text(
                      '@${leetcode['username']}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$totalSolved solved',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Subtle difficulty breakdown
          Row(
            children: [
              _buildMinimalDifficultyChip(
                  'Easy', leetcode['easy'], const Color(0xFF22C55E)),
              const SizedBox(width: 6),
              _buildMinimalDifficultyChip(
                  'Medium', leetcode['medium'], const Color(0xFFF59E0B)),
              const SizedBox(width: 6),
              _buildMinimalDifficultyChip(
                  'Hard', leetcode['hard'], const Color(0xFFEF4444)),
            ],
          ),
          const SizedBox(height: 14),

          // Clean stats row
          Row(
            children: [
              _buildMinimalStat('Rank', '#${leetcode['ranking']}'),
              const SizedBox(width: 16),
              _buildMinimalStat('Rate', '${leetcode['acceptanceRate']}%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalDifficultyChip(String type, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              type,
              style: TextStyle(
                fontSize: 10,
                color: color.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalStat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF334155),
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalGitHubCard() {
    final github = profileData['github'];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Clean header
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF24292F).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    'GH',
                    style: TextStyle(
                      color: Color(0xFF24292F),
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'GitHub',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF334155),
                      ),
                    ),
                    Text(
                      '@${github['username']}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${github['contributions']} contributions',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Stats grid
          Row(
            children: [
              _buildGitHubStat('Repos', '${github['repositories']}'),
              const SizedBox(width: 12),
              _buildGitHubStat('Followers', '${github['followers']}'),
              const SizedBox(width: 12),
              _buildGitHubStat('Stars', '${github['stars']}'),
              const SizedBox(width: 12),
              _buildGitHubStat('Streak', '${github['currentStreak']}d'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGitHubStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF24292F).withOpacity(0.04),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF24292F),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: const Color(0xFF24292F).withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalGeeksforGeeksCard() {
    final gfg = profileData['geeksforgeeks'];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Clean header
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F8D46).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    'GFG',
                    style: TextStyle(
                      color: Color(0xFF2F8D46),
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'GeeksforGeeks',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF334155),
                      ),
                    ),
                    Text(
                      '@${gfg['username']}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF2F8D46).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  gfg['rank'],
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2F8D46),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Stats grid
          Row(
            children: [
              _buildGFGStat('Problems', '${gfg['problemsSolved']}'),
              const SizedBox(width: 12),
              _buildGFGStat('Articles', '${gfg['articles']}'),
              const SizedBox(width: 12),
              _buildGFGStat('Score', '${gfg['score']}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGFGStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF2F8D46).withOpacity(0.04),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2F8D46),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: const Color(0xFF2F8D46).withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
