import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/core/theme/app_theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final List<Map<String, dynamic>> emergencyContacts = [
      {
        "name": "Police",
        "number": "119",
        "icon": FontAwesomeIcons.shieldHalved,
        "color": AppColors.accent,
      },
      {
        "name": "Special Task Force",
        "number": "118",
        "icon": FontAwesomeIcons.userShield,
        "color": AppColors.primary,
      },
      {
        "name": "Hospitals",
        "number": "1990",
        "icon": FontAwesomeIcons.suitcaseMedical,
        "color": Colors.green,
      },
      {
        "name": "Child Protection",
        "number": "1929",
        "icon": FontAwesomeIcons.child,
        "color": Colors.purple,
      },
    ];

    final List<Map<String, dynamic>> guides = [
      {
        "title": "How to make a report",
        "icon": FontAwesomeIcons.fileLines,
        "content":
            "Step 1: Go to Reports → New Report\nStep 2: Select a category\nStep 3: Provide details & media\nStep 4: Submit anonymously",
      },
      {
        "title": "Why anonymity is protected",
        "icon": FontAwesomeIcons.userSecret,
        "content":
            "Your identity is never stored. Reports are encrypted, and only verified data is sent to authorities. Privacy is our top priority.",
      },
      {
        "title": "What happens after submitting",
        "icon": FontAwesomeIcons.timeline,
        "content":
            "1. Your report is logged in the system.\n2. Moderators verify and classify.\n3. Authorities take action if credible.",
      },
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Help & Support"),
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.white, // Active tab text color
            unselectedLabelColor: Colors.white70, // Inactive tab text
            indicatorColor: Colors.yellow, // underline indicator
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            tabs: const [
              Tab(
                icon: Icon(Icons.phone, size: 20),
                text: "Emergency Numbers",
              ),
              Tab(
                icon: Icon(Icons.question_answer, size: 20),
                text: "Guides & FAQ",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // --- Emergency Contacts Tab ---
            ListView(
              padding: const EdgeInsets.all(16),
              children: emergencyContacts.map((contact) {
                return InkWell(
                  onTap: () {
                    // TODO: Implement direct call (url_launcher)
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          contact["color"].withValues(alpha: 0.75),
                          contact["color"].withValues(alpha: 0.25),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: contact["color"].withValues(alpha: 0.35),
                          blurRadius: 6,
                          offset: const Offset(2, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: cs.surface,
                          child: Icon(contact["icon"], color: contact["color"]),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "${contact['name']} (${contact['number']})",
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: cs.onSurface,
                            ),
                          ),
                        ),
                        Icon(Icons.call, color: cs.onPrimary),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            // --- Guides / FAQ Tab ---
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...guides.map((guide) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ExpansionTile(
                      leading: Icon(guide["icon"], color: cs.primary),
                      title: Text(
                        guide["title"],
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            guide["content"],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 24),

                // Footer Section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: cs.primary.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Need more help?",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "If your issue is not covered, contact our support team for further assistance.",
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              // TODO: open email support
                            },
                            icon: const Icon(Icons.email),
                            label: const Text("Email Support"),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: () {
                              // TODO: open feedback form
                            },
                            icon: const Icon(Icons.feedback_outlined),
                            label: const Text("Give Feedback"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
