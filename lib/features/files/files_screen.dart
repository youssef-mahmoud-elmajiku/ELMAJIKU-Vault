import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'files_provider.dart';

class FilesScreen extends ConsumerWidget {
  const FilesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesState = ref.watch(filesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الملفات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
          ),
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () {
              // TODO: Implement sorting
            },
          ),
        ],
      ),
      body: filesState.when(
        data: (files) {
          if (files.isEmpty) {
            return _buildEmptyState();
          }
          return _buildFilesGrid(files, ref);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
              const SizedBox(height: 16),
              const Text('تعذر تحميل الملفات، يرجى المحاولة لاحقاً.'),
              ElevatedButton(
                onPressed: () => ref.read(filesProvider.notifier).loadFiles(),
                child: const Text('إعادة المحاولة'),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Show progress indicator while importing
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('جاري تحديد وتأمين الملفات...')),
          );
          await ref.read(filesProvider.notifier).importFiles();
          if (context.mounted) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تمت إضافة الملفات بنجاح 🔒')),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'لا توجد ملفات حتى الآن',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          SizedBox(height: 8),
          Text(
            'اضغط على زر الإضافة (+) لاستيراد وتشفير ملفاتك.',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFilesGrid(List<dynamic> files, WidgetRef ref) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Responsive count in future
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: files.length,
      itemBuilder: (context, index) {
        final file = files[index];
        return _buildFileCard(context, ref, file);
      },
    );
  }

  Widget _buildFileCard(BuildContext context, WidgetRef ref, dynamic file) {
    IconData iconData;
    Color iconColor;

    switch (file.mimeType) {
      case 'image':
        iconData = Icons.image;
        iconColor = Colors.purpleAccent;
        break;
      case 'video':
        iconData = Icons.video_library;
        iconColor = Colors.blueAccent;
        break;
      case 'audio':
        iconData = Icons.audiotrack;
        iconColor = Colors.orangeAccent;
        break;
      case 'document':
        iconData = Icons.description;
        iconColor = Colors.greenAccent;
        break;
      default:
        iconData = Icons.insert_drive_file;
        iconColor = Colors.grey;
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        children: [
          InkWell(
            onTap: () {
              GoRouter.of(context).push('/viewer', extra: file);
            },
            onLongPress: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('نقل إلى سلة المحذوفات'),
                  content: Text('هل تريد نقل "${file.displayName}" إلى سلة المحذوفات؟'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text('نقل', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                ref.read(filesProvider.notifier).moveToTrash(file.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم نقل الملف إلى سلة المحذوفات')),
                  );
                }
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(iconData, size: 48, color: iconColor),
                  const SizedBox(height: 8),
                  Text(
                    file.displayName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              icon: Icon(
                file.isFavorite ? Icons.star : Icons.star_border,
                color: file.isFavorite ? Colors.yellow : Colors.grey,
                size: 20,
              ),
              onPressed: () {
                ref.read(filesProvider.notifier).toggleFavorite(file.id, !file.isFavorite);
              },
            ),
          ),
        ],
      ),
    );
  }
}
