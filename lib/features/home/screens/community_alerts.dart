// features/alerts/screens/alerts_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

class AlertItem {
  final String id;
  final String title;
  final String category;
  final String location;
  final String excerpt;
  final DateTime publishedAt;
  final List<String> media;
  final bool verified;
  int likes;
  int comments;
  bool userLiked;

  AlertItem({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.excerpt,
    required this.publishedAt,
    this.media = const [],
    this.verified = false,
    this.likes = 0,
    this.comments = 0,
    this.userLiked = false,
  });
}

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final List<AlertItem> _items = List.generate(5, (i) {
    return AlertItem(
      id: "ALERT-${i + 1}",
      title: i.isEven
          ? "Suspicious activity reported near Main Street"
          : "Drug dealing suspected at riverbank area",
      category: i.isEven ? "Assault" : "Drug Activity",
      location: i.isEven ? "Colombo 07" : "Galle Road",
      excerpt:
          "Multiple anonymous reports indicate suspicious behavior near the market. Locals advised to stay careful.",
      publishedAt: DateTime.now().subtract(Duration(hours: i * 3 + 1)),
      media: i.isEven ? ["https://picsum.photos/600/400?random=$i"] : [],
      verified: i % 3 == 0,
      likes: 10 + i,
      comments: 2 + i,
    );
  });

  String _selectedFilter = "All";
  final List<String> _filters = ["All", "Verified", "Near me", "Drugs"];

  void _toggleLike(AlertItem item) {
    setState(() {
      item.userLiked = !item.userLiked;
      item.likes += item.userLiked ? 1 : -1;
    });
  }

  void _openComments(AlertItem item) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text("Comments feature coming soon..."),
        ),
      ),
    );
  }

  Widget _buildFilters(ColorScheme cs) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (ctx, i) {
          final f = _filters[i];
          final selected = f == _selectedFilter;
          return ChoiceChip(
            label: Text(f),
            selected: selected,
            onSelected: (_) => setState(() => _selectedFilter = f),
            selectedColor: cs.primary.withValues(alpha: 0.15),
            backgroundColor: cs.surface,
            labelStyle: TextStyle(
              color: selected ? cs.primary : cs.onSurface,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAlertCard(AlertItem item, ThemeData theme, ColorScheme cs) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Icon(FontAwesomeIcons.bell, size: 16, color: cs.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (item.verified)
                  Icon(
                    FontAwesomeIcons.circleCheck,
                    size: 16,
                    color: Colors.green,
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // Image
            if (item.media.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  item.media.first,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            if (item.media.isNotEmpty) const SizedBox(height: 10),

            // Excerpt
            Text(
              item.excerpt,
              style: theme.textTheme.bodyMedium,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),

            // Location + time
            Row(
              children: [
                Icon(FontAwesomeIcons.locationDot, size: 14, color: cs.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    item.location,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
                Text(
                  DateFormat.yMMMd().add_jm().format(item.publishedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
            const Divider(height: 20),

            // Actions
            Row(
              children: [
                InkWell(
                  onTap: () => _toggleLike(item),
                  borderRadius: BorderRadius.circular(8),
                  child: Row(
                    children: [
                      Icon(
                        FontAwesomeIcons.thumbsUp,
                        size: 16,
                        color: item.userLiked ? cs.primary : cs.onSurface,
                      ),
                      const SizedBox(width: 6),
                      Text("${item.likes}"),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                InkWell(
                  onTap: () => _openComments(item),
                  borderRadius: BorderRadius.circular(8),
                  child: Row(
                    children: [
                      Icon(
                        FontAwesomeIcons.comment,
                        size: 16,
                        color: cs.onSurface,
                      ),
                      const SizedBox(width: 6),
                      Text("${item.comments}"),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.share, size: 18, color: cs.primary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Community Alerts"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildFilters(cs),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (ctx, i) => _buildAlertCard(_items[i], theme, cs),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
