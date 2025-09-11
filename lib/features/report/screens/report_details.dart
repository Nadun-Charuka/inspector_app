// features/report/screens/report_details_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

class ReportDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> report;

  const ReportDetailsScreen({super.key, required this.report});

  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsScreenState();
}

class _ReportDetailsScreenState extends State<ReportDetailsScreen> {
  final PageController _mediaController = PageController();
  int _mediaIndex = 0;
  bool _showFullDesc = false;
  bool _flaggedUrgent = false;

  @override
  void dispose() {
    _mediaController.dispose();
    super.dispose();
  }

  Color _statusColor(String status, ColorScheme cs) {
    switch (status.toLowerCase()) {
      case 'verified':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return cs.onSurface.withValues(alpha: .6);
    }
  }

  String _formatDate(Object? dt) {
    if (dt == null) return '-';
    final DateTime d = dt is DateTime ? dt : (dt as dynamic).toDate();
    return DateFormat.yMMMd().add_jm().format(d);
  }

  Widget _buildMediaPreview(BuildContext context) {
    final media = List<String>.from(widget.report['media'] ?? []);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    if (media.isEmpty) {
      return Container(
        color: theme.cardColor,
        alignment: Alignment.center,
        child: Icon(
          FontAwesomeIcons.photoFilm,
          size: 64,
          color: cs.onSurface.withValues(alpha: .25),
        ),
      );
    }

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            children: [
              PageView.builder(
                controller: _mediaController,
                itemCount: media.length,
                onPageChanged: (i) => setState(() => _mediaIndex = i),
                itemBuilder: (ctx, i) {
                  final src = media[i];
                  final isVideo = src.toLowerCase().endsWith('.mp4');
                  return InkWell(
                    onTap: () {
                      // TODO: open full-screen media viewer
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        image: !isVideo
                            ? DecorationImage(
                                image: NetworkImage(src),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: isVideo
                          ? Center(
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.black45,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: const Icon(
                                  Icons.play_arrow,
                                  size: 56,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          : null,
                    ),
                  );
                },
              ),

              // index label
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: cs.surface.withValues(alpha: .8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_mediaIndex + 1}/${media.length}',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Thumbnails
        const SizedBox(height: 8),
        SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: media.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (ctx, i) {
              final src = media[i];
              final isVideo = src.toLowerCase().endsWith('.mp4');
              return GestureDetector(
                onTap: () => _mediaController.animateToPage(
                  i,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 100,
                        height: 64,
                        color: theme.cardColor,
                        child: Image.network(
                          src,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            FontAwesomeIcons.image,
                            color: cs.onSurface.withValues(alpha: .2),
                          ),
                        ),
                      ),
                    ),
                    if (isVideo)
                      const Icon(
                        Icons.play_circle_fill,
                        size: 28,
                        color: Colors.white70,
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMetadata(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final rpt = widget.report;
    final statusColor = _statusColor((rpt['status'] ?? '').toString(), cs);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Chips row
        Row(
          children: [
            Chip(
              label: Text(rpt['category'] ?? 'Unknown'),
              backgroundColor: cs.primary.withValues(alpha: .12),
              labelStyle: theme.textTheme.bodySmall?.copyWith(
                color: cs.primary,
              ),
            ),
            const SizedBox(width: 8),
            Chip(
              label: Text(rpt['status'] ?? 'Unknown'),
              backgroundColor: statusColor.withValues(alpha: .12),
              labelStyle: theme.textTheme.bodySmall?.copyWith(
                color: statusColor,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.bolt, size: 18),
                const SizedBox(width: 6),
                Text('Priority', style: theme.textTheme.bodySmall),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${rpt['priority'] ?? 0}',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Dates
        Row(
          children: [
            Icon(FontAwesomeIcons.calendar, size: 16, color: cs.onSurface),
            const SizedBox(width: 8),
            Text(
              'Incident: ${_formatDate(rpt['incidentAt'])}',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(width: 12),
            Icon(FontAwesomeIcons.clock, size: 16, color: cs.onSurface),
            const SizedBox(width: 8),
            Text(
              'Submitted: ${_formatDate(rpt['submittedAt'])}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCredibility(BuildContext context) {
    final theme = Theme.of(context);
    final rpt = widget.report;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Credibility',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(FontAwesomeIcons.users, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              '${rpt['corroboration'] ?? 0} corroborating reports',
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(FontAwesomeIcons.userCheck, color: Colors.indigo),
            const SizedBox(width: 8),
            Text(
              'Reputation impact: +${rpt['reputationImpact'] ?? 0}',
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final rpt = widget.report;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: cs.surface,
            automaticallyImplyLeading: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: cs.onSurface),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.share, color: cs.onSurface),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(
                  FontAwesomeIcons.bell,
                  color: _flaggedUrgent ? Colors.red : cs.onSurface,
                ),
                onPressed: () {
                  setState(() => _flaggedUrgent = !_flaggedUrgent);
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildMediaPreview(context),
            ),
            title: Text(
              rpt['category'] ?? 'Report Details',
              style: theme.textTheme.titleLarge,
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMetadata(context),
                  const SizedBox(height: 16),

                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rpt['description'] ?? '-',
                    maxLines: _showFullDesc ? null : 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: () =>
                        setState(() => _showFullDesc = !_showFullDesc),
                    child: Text(_showFullDesc ? 'Show less' : 'Read more'),
                  ),

                  const SizedBox(height: 12),
                  _buildCredibility(context),
                  const SizedBox(height: 24),

                  // Updates / Notes Section (instead of FAB)
                  Text(
                    'Updates',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      // TODO: open bottom sheet add update
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Anonymous Update'),
                  ),
                  const SizedBox(height: 36),

                  // Quick Actions
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.call),
                          label: const Text('Contact Help'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.report_problem),
                        label: const Text('Report Issue'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
