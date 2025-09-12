import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/features/home/screens/community_alerts.dart';
import 'package:inspector_app/features/report/screens/create_report.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final List<HomeItem> homeItems = [
      HomeItem(
        title: "Create Report",
        icon: FontAwesomeIcons.fileCirclePlus,
        color: cs.primary,
        badge: "NEW",
        badgeColor: Colors.green,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => CreateReportScreen(),
            ),
          );
        },
      ),
      HomeItem(
        title: "Community Alerts",
        icon: FontAwesomeIcons.bell,
        color: Colors.orange,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AlertsScreen(),
            ),
          );
        },
      ),

      // HomeItem(
      //   title: "Emergency Numbers",
      //   icon: FontAwesomeIcons.phone,
      //   color: Colors.red,
      //   subtitle: "Quick access to hotlines",
      //   onTap: () {
      //     // TODO: Navigate to emergency contacts
      //   },
      // ),
      // HomeItem(
      //   title: "Tips & Guidelines",
      //   icon: FontAwesomeIcons.lightbulb,
      //   color: Colors.amber.shade700,
      //   subtitle: "Stay safe, know your rights",
      //   onTap: () {
      //     // TODO: Navigate to safety tips / help articles
      //   },
      // ),
      HomeItem(
        title: "Reputation Score",
        icon: FontAwesomeIcons.star,
        color: Colors.indigo,
        badge: "COMING SOON",
        badgeColor: Colors.orange,
        onTap: () {
          // TODO: Show reputation score (future feature)
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Inspector"),
        centerTitle: true,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                'assets/images/inspector2.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: homeItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, index) {
            final item = homeItems[index];
            return HomeCard(item: item);
          },
        ),
      ),
    );
  }
}

/// Reusable Home Card
class HomeCard extends StatelessWidget {
  final HomeItem item;
  const HomeCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: item.onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 3,
        shadowColor: item.color.withValues(alpha: 0.3),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: item.color.withValues(alpha: 0.08),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Icon(item.icon, color: item.color, size: 48),
                  if (item.badge != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      margin: const EdgeInsets.only(top: 2, right: 2),
                      decoration: BoxDecoration(
                        color: item.badgeColor ?? Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item.badge!,
                        style: tt.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: tt.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (item.subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  item.subtitle!,
                  textAlign: TextAlign.center,
                  style: tt.bodySmall?.copyWith(
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Model for home items
class HomeItem {
  final String title;
  final IconData icon;
  final Color color;
  final String? subtitle;
  final String? badge;
  final Color? badgeColor;
  final VoidCallback onTap;

  HomeItem({
    required this.title,
    required this.icon,
    required this.color,
    this.subtitle,
    this.badge,
    this.badgeColor,
    required this.onTap,
  });
}
