// features/alerts/screens/alerts_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

/// Small color helper to match your project guideline:
/// Use `.withValues(alpha: ...)` instead of `.withOpacity(...)`.
extension ColorUtils on Color {
  Color withValues({double? alpha}) => withValues(alpha: 1.0);
}

/// Sample alert model (replace with real model / Firestore doc)
class AlertItem {
  final String id;
  final String title;
  final String category;
  final String location;
  final String excerpt;
  final DateTime publishedAt;
  final List<String> media; // image/video urls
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
  final List<AlertItem> _items = List.generate(6, (i) {
    return AlertItem(
      id: 'ALERT-${1000 + i}',
      title: i % 2 == 0
          ? 'Suspicious activity reported near Main Street'
          : 'Drug dealing suspected at riverbank area',
      category: i % 2 == 0 ? 'Assault' : 'Drug Activity',
      location: i % 2 == 0 ? 'Colombo 07' : 'Galle Road',
      excerpt:
          'Multiple anonymous reports indicate suspicious behavior near the market. Locals warned to stay careful.',
      publishedAt: DateTime.now().subtract(Duration(hours: i * 5 + 1)),
      media: i % 3 == 0
          ? ['https://picsum.photos/600/400?random=${i + 1}']
          : [],
      verified: i % 4 == 0,
      likes: 5 + i * 2,
      comments: 1 + i,
      userLiked: false,
    );
  });

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool _loadingMore = false;
  bool _subscribed = false;
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All',
    'Verified',
    'Near me',
    'Drugs',
    'Child Abuse',
  ];

  @override
  void initState() {
    super.initState();
    // Placeholder for pagination listener
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >
              _scrollController.position.maxScrollExtent - 200 &&
          !_loadingMore) {
        _loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    // TODO: Fetch fresh alerts from API/Firestore
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      // pretend refreshed: shuffle list
      _items.shuffle();
    });
  }

  Future<void> _loadMore() async {
    setState(() => _loadingMore = true);
    // TODO: Implement pagination with real API / firestore queries
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _items.addAll(
        List.generate(3, (i) {
          final idx = _items.length + i;
          return AlertItem(
            id: 'ALERT-${1000 + idx}',
            title: 'New alert item #$idx',
            category: 'Other',
            location: 'Unknown',
            excerpt: 'Short excerpt for the newly loaded alert.',
            publishedAt: DateTime.now().subtract(Duration(hours: idx + 2)),
            media: idx % 2 == 0
                ? ['https://picsum.photos/600/400?random=${idx}']
                : [],
            verified: idx % 5 == 0,
            likes: idx,
            comments: idx % 3,
            userLiked: false,
          );
        }),
      );
      _loadingMore = false;
    });
  }

  void _toggleLike(AlertItem item) {
    setState(() {
      item.userLiked = !item.userLiked;
      item.likes += item.userLiked ? 1 : -1;
    });
    // TODO: send like/unlike to backend anonymously
  }

  void _openComments(AlertItem item) {
    // open bottom sheet with comments and add comment field
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final commentController = TextEditingController();
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.6,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Comments',
                          style: Theme.of(ctx).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          '${item.comments}',
                          style: Theme.of(ctx).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemBuilder: (c, i) {
                        // TODO: load real comments from backend
                        return ListTile(
                          leading: CircleAvatar(child: Text('U$i')),
                          title: Text('Anonymous user #$i'),
                          subtitle: Text('Thanks for reporting — stay safe.'),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemCount: 6,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: commentController,
                            decoration: const InputDecoration(
                              hintText: 'Write a comment...',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            // TODO: submit comment anonymously
                            Navigator.of(ctx).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Comment submitted (anonymous)'),
                              ),
                            );
                          },
                          child: const Text('Send'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _openShare(AlertItem item) {
    // TODO: use share_plus package to share content
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Share pressed')));
  }

  Widget _buildSearchAndActions(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      children: [
        // Search field
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search alerts (location, category, keyword)...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  isDense: true,
                ),
                onChanged: (q) {
                  // TODO: apply search filter in backend / local filtering
                },
              ),
            ),
            const SizedBox(width: 12),
            // Subscribe toggle
            ElevatedButton.icon(
              onPressed: () => setState(() => _subscribed = !_subscribed),
              icon: Icon(
                _subscribed
                    ? Icons.notifications_active
                    : Icons.notifications_none,
              ),
              label: Text(_subscribed ? 'Subscribed' : 'Subscribe'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _subscribed ? cs.primary : cs.surface,
                foregroundColor: _subscribed ? cs.onPrimary : cs.onSurface,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Filter chips row
        SizedBox(
          height: 40,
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
                selectedColor: cs.primary.withValues(alpha: .14),
                backgroundColor: cs.surface,
                labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selected ? cs.primary : cs.onSurface,
                ),
                side: BorderSide(
                  color: selected
                      ? cs.primary
                      : cs.onSurface.withValues(alpha: .08),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAlertCard(AlertItem item) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final statusBadge = item.verified
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(FontAwesomeIcons.check, size: 14, color: cs.primary),
                const SizedBox(width: 6),
                Text(
                  'Verified',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: cs.primary,
                  ),
                ),
              ],
            ),
          )
        : const SizedBox();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // TODO: open full alert details screen
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // Header row: category + time + badge
              Row(
                children: [
                  Chip(
                    label: Text(item.category),
                    backgroundColor: cs.primary.withValues(alpha: .10),
                    labelStyle: theme.textTheme.labelSmall?.copyWith(
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        DateFormat.yMMMd().add_jm().format(item.publishedAt),
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      statusBadge,
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Content row: thumbnail + excerpt + location
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // thumbnail or placeholder
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 110,
                      height: 78,
                      color: theme.cardColor,
                      child: item.media.isNotEmpty
                          ? Image.network(
                              item.media.first,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Icon(
                                FontAwesomeIcons.image,
                                color: cs.onSurface.withValues(alpha: .18),
                              ),
                            )
                          : Icon(
                              FontAwesomeIcons.image,
                              color: cs.onSurface.withValues(alpha: .12),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.excerpt,
                          style: theme.textTheme.bodyMedium,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.locationDot,
                              size: 14,
                              color: cs.onSurface,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                item.location,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Action row: like / comment / share / corroboration
              Row(
                children: [
                  // Like
                  InkWell(
                    onTap: () => _toggleLike(item),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            FontAwesomeIcons.thumbsUp,
                            size: 16,
                            color: item.userLiked ? cs.primary : cs.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${item.likes}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Comment
                  InkWell(
                    onTap: () => _openComments(item),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            FontAwesomeIcons.comment,
                            size: 16,
                            color: cs.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${item.comments}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Corroboration indicator
                  if (item.verified)
                    Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.users,
                          size: 14,
                          color: cs.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Corroborated',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: cs.primary,
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(width: 12),

                  // Share
                  InkWell(
                    onTap: () => _openShare(item),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.share, size: 16, color: cs.onSurface),
                          const SizedBox(width: 6),
                          Text('Share', style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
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
        title: const Text('Community Alerts'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // TODO: toggle map/list view or open map page
            },
            icon: Icon(FontAwesomeIcons.mapLocationDot, color: cs.onSurface),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              _buildSearchAndActions(context),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: _items.length + (_loadingMore ? 1 : 0),
                  itemBuilder: (ctx, i) {
                    if (i >= _items.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: CircularProgressIndicator(color: cs.primary),
                        ),
                      );
                    }
                    final item = _items[i];
                    // optional: apply filter/search locally for prototype
                    if (_selectedFilter == 'Verified' && !item.verified)
                      return const SizedBox.shrink();
                    // TODO: apply search filter
                    return _buildAlertCard(item);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
