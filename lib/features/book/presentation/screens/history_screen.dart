import 'package:ai_book_app/features/auth/presintitation/screens/login_screen.dart';
import 'package:ai_book_app/features/book/presentation/controller/book_controller.dart';
import 'package:ai_book_app/features/book/presentation/screens/detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

enum HistorySort { newest, rating }

class _HistoryScreenState extends State<HistoryScreen> {
  late final BookController c;
  final _searchCtrl = TextEditingController();
  HistorySort _sort = HistorySort.newest;

  @override
  void initState() {
    super.initState();
    c = Get.find<BookController>();
    _searchCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<dynamic> _filtered() {
    final q = _searchCtrl.text.trim().toLowerCase();
    final list = c.summaries.toList();

    final filtered = q.isEmpty
        ? list
        : list.where((e) {
            final title = (e.title ?? '').toString().toLowerCase();
            final author = (e.author ?? '').toString().toLowerCase();
            final summary = (e.summary ?? '').toString().toLowerCase();
            return title.contains(q) ||
                author.contains(q) ||
                summary.contains(q);
          }).toList();

    if (_sort == HistorySort.rating) {
      filtered.sort((a, b) {
        final ar = (a.rating is int)
            ? a.rating as int
            : int.tryParse('${a.rating}') ?? 0;
        final br = (b.rating is int)
            ? b.rating as int
            : int.tryParse('${b.rating}') ?? 0;
        return br.compareTo(ar);
      });
    } else {
      filtered.sort((a, b) {
        return 0;
      });
    }
    return filtered;
  }

  void _confirmClearAll() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Clear history?'),
        content: const Text('This will remove all saved summaries.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (ok == true) c.clearAll();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        scrolledUnderElevation: 2,
        centerTitle: true,
        title: const Text(
          'History',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Get.offAll(() => const LoginScreen());
            },
            icon: const Icon(Icons.logout),
          ),
          IconButton(
            tooltip: 'Clear all history',
            onPressed: _confirmClearAll,
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ======= SEARCH + SORT ROW =======
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.deepPurpleAccent,
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurpleAccent.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchCtrl,
                        style: const TextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.deepPurpleAccent,
                            size: 26,
                          ),
                          hintText: 'Search by title, author, or text',
                          hintStyle: TextStyle(
                            color: Colors.deepPurpleAccent.withOpacity(0.5),
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  PopupMenuButton<HistorySort>(
                    tooltip: 'Sort',
                    onSelected: (v) => setState(() => _sort = v),
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        value: HistorySort.newest,
                        child: ListTile(
                          leading: const Icon(Icons.schedule),
                          title: const Text('Newest'),
                          selected: _sort == HistorySort.newest,
                        ),
                      ),
                      PopupMenuItem(
                        value: HistorySort.rating,
                        child: ListTile(
                          leading: const Icon(Icons.star),
                          title: const Text('Highest rating'),
                          selected: _sort == HistorySort.rating,
                        ),
                      ),
                    ],
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _sort == HistorySort.rating
                                ? Icons.star
                                : Icons.schedule,
                            color: Colors.deepPurpleAccent,
                            size: 22,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _sort == HistorySort.rating ? 'Rating' : 'Newest',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                          const Icon(
                            Icons.expand_more,
                            color: Colors.deepPurpleAccent,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ======= LIST =======
            Expanded(
              child: Obx(() {
                if (c.summaries.isEmpty) {
                  return _EmptyHistory(theme: theme);
                }

                final items = _filtered();
                if (items.isEmpty) {
                  return const Center(
                    child: Text(
                      'No results found',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final e = items[i];
                    final String title = (e.title ?? '').toString();
                    final String author = (e.author ?? '').toString();
                    final String summary = (e.summary ?? '').toString();
                    final int rating = (e.rating is int)
                        ? e.rating as int
                        : int.tryParse('${e.rating}') ?? 0;

                    return Dismissible(
                      key: ValueKey('hist_${title}_$i'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) {
                        c.deleteSummary(e);
                        Get.snackbar(
                          'Deleted',
                          'Summary removed from history',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      child: _HistoryTile(
                        title: title,
                        author: author,
                        summary: summary,
                        rating: rating.clamp(0, 5),
                        onTap: () {
                          Get.to(
                            () => DetailScreen(
                              image:
                                  "https://image.pollinations.ai/prompt/$summary",
                              title: title,
                              author: author,
                              summary: summary,
                              rating: rating.clamp(0, 5),
                            ),
                          );
                        },
                        onShare: () {
                          final text =
                              '$title${author.isNotEmpty ? " — $author" : ""}\nRating: ${"★" * rating}\n\n$summary';
                          // Implement sharing logic here, e.g., Clipboard.setData or share_plus package
                          Get.snackbar(
                            'Copied',
                            'Summary copied for sharing',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_toggle_off,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No history yet',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your summarized books will appear here.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.title,
    required this.author,
    required this.summary,
    required this.rating,
    required this.onTap,
    required this.onShare,
  });

  final String title;
  final String author;
  final String summary;
  final int rating;
  final VoidCallback onTap;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.white,
      elevation: 2,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        splashColor: Colors.deepPurpleAccent.withOpacity(0.3),
        highlightColor: Colors.deepPurpleAccent.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  "https://image.pollinations.ai/prompt/$summary",
                  height: 140,
                  width: 100,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      height: 140,
                      width: 100,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(
                        value: progress.expectedTotalBytes != null
                            ? progress.cumulativeBytesLoaded /
                                  progress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    height: 140,
                    width: 100,
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.broken_image,
                      size: 48,
                      color: Colors.grey,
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
                        Expanded(
                          child: Text(
                            title.isEmpty ? 'Untitled' : title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              overflow: TextOverflow.ellipsis,
                            ),
                            maxLines: 1,
                          ),
                        ),
                        IconButton(
                          onPressed: onShare,
                          icon: const Icon(Icons.share_outlined, size: 22),
                          splashRadius: 22,
                          tooltip: 'Share',
                        ),
                      ],
                    ),
                    if (author.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2, bottom: 6),
                        child: Text(
                          author,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(
                          i < rating
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          size: 20,
                          color: Colors.amber.shade700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      summary,
                      style: theme.textTheme.bodyMedium,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
