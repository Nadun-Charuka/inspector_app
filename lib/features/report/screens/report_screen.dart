import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/features/report/screens/create_report.dart';
import 'package:inspector_app/features/report/screens/report_details.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final List<Map<String, dynamic>> myReports = [
    {
      "id": "AB4865",
      "category": "Corruption",
      "status": "Pending",
      "date": "2025-09-01",
      "location": "Colombo",
      "description": "Bribery case reported at a government office.",
    },
    {
      "id": "CD2781",
      "category": "Drug Dealing",
      "status": "Verified",
      "date": "2025-08-28",
      "location": "Kandy",
      "description": "Suspicious activity reported near a school.",
    },
    {
      "id": "EF9932",
      "category": "Child Abuse",
      "status": "Rejected",
      "date": "2025-08-15",
      "location": "Galle",
      "description": "Unverified report lacking sufficient evidence.",
    },
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Verified":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      case "Rejected":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Reports"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: myReports.length,
        itemBuilder: (context, index) {
          final report = myReports[index];
          final statusColor = _statusColor(report["status"]);

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 3,
            shadowColor: statusColor.withValues(alpha: 0.3),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ReportDetailsScreen(report: report),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top row: Icon + Report ID + Status Chip
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.fileLines,
                              color: cs.primary,
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "ID: ${report['id']}",
                              style: tt.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Chip(
                          label: Text(
                            report["status"],
                            style: tt.labelMedium?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          backgroundColor: statusColor.withValues(alpha: .15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Category + Date
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.tag, size: 16, color: cs.primary),
                        const SizedBox(width: 6),
                        Text(
                          report["category"],
                          style: tt.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          FontAwesomeIcons.calendar,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          report["date"],
                          style: tt.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Location
                    Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.locationDot,
                          size: 16,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          report["location"],
                          style: tt.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Description preview
                    Text(
                      report["description"],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: tt.bodySmall?.copyWith(
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),

      // Floating Action Button → Create Report
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => CreateReportScreen(),
            ),
          );
        },
        icon: const Icon(FontAwesomeIcons.plus),
        label: const Text("New Report"),
        backgroundColor: cs.primary,
      ),
    );
  }
}
